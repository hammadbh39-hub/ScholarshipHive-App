import 'dart:async';
import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../home_screen.dart';
import '../pms/pms_portal_screen.dart';

/// Student-facing admission and visa portal for ScholarshipHive.
///
/// This screen is intentionally local-only: it does not read/write the Excel
/// workbook and does not sync with a backend. Data is saved per student email
/// on this device. For account isolation, pass studentEmail when opening the
/// screen (Firebase login should provide user.email).
///
/// Team-only data such as passwords, refund/cancellation risk notes, daily email
/// monitoring and internal remarks is not shown in the student portal.

typedef StudentDocumentUpload = Future<bool> Function(
    String category,
    PlatformFile file,
    );

class PortalStore extends ChangeNotifier {
  PortalStore({String storageKey = 'default'})
      : _storageKey = _normaliseStorageKey(storageKey);

  String _storageKey;
  bool _loaded = false;
  final Map<String, String> values = <String, String>{};

  static String _normaliseStorageKey(String value) {
    final cleaned = value.trim().toLowerCase().replaceAll(
      RegExp(r'[^a-z0-9@._-]+'),
      '_',
    );
    return cleaned.isEmpty ? 'default' : cleaned;
  }

  String get _prefsKey => 'scholarship_hive_admission_visa_v1_$_storageKey';

  Future<void> loadPersisted({String? identity}) async {
    if (identity != null && identity.trim().isNotEmpty) {
      _storageKey = _normaliseStorageKey(identity);
    }
    values.clear();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is Map) {
          values
            ..clear()
            ..addAll(decoded.map(
                  (key, value) => MapEntry(key.toString(), value?.toString() ?? ''),
            ));
        }
      }
    } catch (_) {
      // If saved data cannot be read, keep a fresh local workspace.
    }
    _loaded = true;
    super.notifyListeners();
  }

  void saveValues(Map<String, String> updates) {
    values.addAll(updates);
    notifyListeners();
  }

  void setIfEmpty(String key, String value) {
    if ((values[key] ?? '').trim().isEmpty && value.trim().isNotEmpty) {
      values[key] = value;
      notifyListeners();
    }
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_loaded) unawaited(_persist());
  }

  Future<void> _persist() async {
    if (!_loaded) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, jsonEncode(values));
    } catch (_) {
      // Keep the portal usable if local persistence is temporarily unavailable.
    }
  }
}

/// A lightweight session marker for existing app flow compatibility.
/// It stores the email/name only, never the password.
class StudentPortalSession {
  static const String _loggedInKey = 'scholarship_hive_student_logged_in';
  static const String _emailKey = 'scholarship_hive_student_email';
  static const String _nameKey = 'scholarship_hive_student_name';

  static Future<void> save({required String email, required String name}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, true);
    await prefs.setString(_emailKey, email.trim().toLowerCase());
    await prefs.setString(
      _nameKey,
      name.trim().isEmpty ? 'Student' : name.trim(),
    );
  }

  static Future<Map<String, String>?> restore() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_loggedInKey) != true) return null;
    final email = prefs.getString(_emailKey) ?? '';
    if (email.trim().isEmpty) return null;
    return <String, String>{
      'email': email,
      'name': prefs.getString(_nameKey) ?? 'Student',
    };
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loggedInKey);
    await prefs.remove(_emailKey);
    await prefs.remove(_nameKey);
  }
}

class StudentPortalScreen extends StatefulWidget {
  const StudentPortalScreen({
    super.key,
    this.studentName = 'Student',
    this.studentEmail,
    this.store,
    this.onUploadDocument,
    this.onLogout,
    this.onGoHome,
    this.onChangePassword,
    this.onDeleteAccountRequest,
  });

  final String studentName;
  final String? studentEmail;
  final PortalStore? store;
  // Kept for compatibility with existing call sites. This simplified portal
  // tracks document requirements/statuses rather than uploading files.
  final StudentDocumentUpload? onUploadDocument;
  final VoidCallback? onLogout;
  final VoidCallback? onGoHome;
  final Future<bool> Function(String currentPassword, String newPassword)?
  onChangePassword;
  final Future<bool> Function()? onDeleteAccountRequest;

  @override
  State<StudentPortalScreen> createState() => _StudentPortalScreenState();
}

class _StudentPortalScreenState extends State<StudentPortalScreen> {
  late final PortalStore _store = widget.store ?? PortalStore();

  int _selectedIndex = 0;
  bool _portalLoading = true;
  bool _darkMode = false;
  String _resolvedStudentName = 'Student';
  String _resolvedStudentEmail = '';
  final Map<String, TextEditingController> _controllers =
  <String, TextEditingController>{};

  static const Color _navy = Color(0xFF101A34);
  static const Color _blue = Color(0xFF3157D5);
  static const Color _cyan = Color(0xFF00B8D9);
  static const Color _pageBackground = Color(0xFFF5F7FC);

  static const List<_PortalNavItem> _navItems = <_PortalNavItem>[
    _PortalNavItem('My File', Icons.dashboard_rounded),
    _PortalNavItem('Required Documents', Icons.folder_copy_outlined),
    _PortalNavItem('Admission Tracking', Icons.assignment_outlined),
    _PortalNavItem('Visa Filing', Icons.fact_check_outlined),
    _PortalNavItem('Your Team & Details', Icons.groups_2_outlined),
  ];

  static const List<String> _requiredDocuments = <String>[
    'Passport',
    'Academic Transcripts',
    'Degree / Certificate',
    'CV / Resume',
    'Statement of Purpose',
    'Recommendation Letters',
    'English Language Test',
    'Financial Documents',
  ];

  static const List<_PortalField> _admissionFields = <_PortalField>[
    _PortalField('Student Name', readOnly: true),
    _PortalField('Email Id', readOnly: true, keyboardType: TextInputType.emailAddress),
    _PortalField('Registration Date', hint: 'YYYY-MM-DD'),
    _PortalField('Last Degree'),
    _PortalField('GPA', hint: 'e.g. 3.53 / 4.00'),
    _PortalField('Intake', hint: 'e.g. Fall 2027'),
    _PortalField('Applied For', hint: 'Country / university / programme', maxLines: 2),
    _PortalField('IELTS', hint: 'Score or exemption status'),
    _PortalField(
      'DOCUMENTS Status',
      options: <String>['Not started', 'Pending', 'In progress', 'Done', 'Not required'],
    ),
    _PortalField('Update Names of Pending Document', hint: 'List outstanding documents', maxLines: 3),
    _PortalField('Documentation Request Date', hint: 'YYYY-MM-DD'),
    _PortalField('Documents Drive Link', hint: 'Paste the shared folder link', keyboardType: TextInputType.url, maxLines: 2),
    _PortalField('Admission in University', hint: 'University name or current stage', maxLines: 2),
    _PortalField('Course Name'),
    _PortalField(
      'Application Status (Offer Received/Pending)',
      options: <String>['Pending', 'In progress', 'Offer Received', 'Rejected', 'Withdrawn'],
    ),
    _PortalField(
      'Enrollement Summary Status',
      options: <String>['Pending', 'Received', 'In progress', 'Not required'],
    ),
    _PortalField('Enrollement Summary Received Date', hint: 'YYYY-MM-DD'),
  ];

  static const List<_PortalField> _visaFields = <_PortalField>[
    _PortalField(
      'Embassy Visa Submission',
      options: <String>['Not started', 'In progress', 'Submitted', 'Not required'],
    ),
    _PortalField(
      'Visa Checklist Shared',
      options: <String>['Pending', 'Yes', 'No'],
    ),
    _PortalField('Student Sponsor', hint: 'Name and relationship'),
    _PortalField('Visa Checklist Shared Date', hint: 'YYYY-MM-DD'),
    _PortalField(
      'Financial Documents Received and Verified',
      options: <String>['Pending', 'Partially received', 'Received', 'Verified', 'Not required'],
    ),
    _PortalField('Financial Documents (Missing or pending)', maxLines: 3),
    _PortalField(
      'CIMEA/DoV Received',
      options: <String>['Pending', 'Yes', 'No', 'Not applicable'],
    ),
    _PortalField('CIMEA/DoV Received Date', hint: 'YYYY-MM-DD'),
    _PortalField(
      'Visa Form Filled by Processor or Client',
      options: <String>['Not started', 'Processor', 'Client', 'Completed'],
    ),
    _PortalField(
      'Health Insurance Purchased',
      options: <String>['Pending', 'Yes', 'No', 'Not required'],
    ),
    _PortalField(
      'Flight Booking/Hotel Reservations',
      options: <String>['Not started', 'In progress', 'Booked', 'Not required'],
    ),
    _PortalField(
      'Appointment Status',
      options: <String>['Pending', 'Booked', 'Attended', 'Rescheduled', 'Not required'],
    ),
    _PortalField('Appointment Date', hint: 'YYYY-MM-DD'),
    _PortalField('Visa Submitted Date', hint: 'YYYY-MM-DD'),
    _PortalField(
      'Visa Status (Pending/Received)',
      options: <String>['Pending', 'Under review', 'Received', 'Refused', 'Additional documents requested'],
    ),
    _PortalField('Visa Decision Received Date', hint: 'YYYY-MM-DD'),
  ];

  String _key(String section, String label) => '$section::$label';

  String _value(String section, String label, {String fallback = ''}) {
    return _store.values[_key(section, label)] ?? fallback;
  }

  @override
  void initState() {
    super.initState();
    _resolvedStudentName = widget.studentName.trim().isEmpty
        ? 'Student'
        : widget.studentName.trim();
    _initialisePortal();
  }

  Future<void> _initialisePortal() async {
    var identity = widget.studentEmail?.trim().toLowerCase() ?? '';
    User? firebaseUser;
    try {
      firebaseUser = FirebaseAuth.instance.currentUser;
    } catch (_) {
      // The portal can still use the app-provided email/session without Firebase.
    }
    if (identity.isEmpty) identity = firebaseUser?.email?.trim().toLowerCase() ?? '';

    try {
      final session = await StudentPortalSession.restore();
      if (identity.isEmpty) identity = session?['email']?.trim().toLowerCase() ?? '';
      final sessionEmail = session?['email']?.trim().toLowerCase() ?? '';
      if ((_resolvedStudentName.isEmpty || _resolvedStudentName == 'Student') &&
          firebaseUser?.displayName?.trim().isNotEmpty == true) {
        _resolvedStudentName = firebaseUser!.displayName!.trim();
      } else if ((_resolvedStudentName.isEmpty || _resolvedStudentName == 'Student') &&
          session != null && sessionEmail == identity) {
        _resolvedStudentName = session['name'] ?? 'Student';
      }
    } catch (_) {
      // Continue with the identity provided by the app login flow.
    }

    if (_resolvedStudentName == 'Student' && identity.contains('@')) {
      _resolvedStudentName = identity.split('@').first;
    }
    _resolvedStudentEmail = identity;
    final storageIdentity = identity.isNotEmpty ? identity : _resolvedStudentName;
    await _store.loadPersisted(identity: storageIdentity);

    _store.setIfEmpty(_key('Admission Tracking', 'Student Name'), _resolvedStudentName);
    if (identity.isNotEmpty) {
      _store.setIfEmpty(_key('Admission Tracking', 'Email Id'), identity);
    }

    if (mounted) setState(() => _portalLoading = false);
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    if (widget.store == null) _store.dispose();
    super.dispose();
  }

  void _goHome() {
    if (!mounted) return;
    // Always open the app's actual HomeScreen, clearing the portal/login route.
    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil<void>(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
          (route) => false,
    );
  }

  Future<void> _logout() async {
    await StudentPortalSession.clear();
    if (!mounted) return;
    if (widget.onLogout != null) {
      widget.onLogout!.call();
    } else {
      try {
        await FirebaseAuth.instance.signOut();
      } catch (_) {
        // A local/demo portal session may not have Firebase configured.
      }
      if (mounted) _goHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final pageBackground = _darkMode ? const Color(0xFF0B1220) : _pageBackground;
    final textColor = _darkMode ? Colors.white : _navy;

    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) => Theme(
        data: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: _blue,
            brightness: _darkMode ? Brightness.dark : Brightness.light,
          ),
          scaffoldBackgroundColor: pageBackground,
          cardTheme: CardThemeData(
            color: _darkMode ? const Color(0xFF151F31) : Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: BorderSide(
                color: _darkMode ? Colors.white10 : const Color(0xFFE7EBF3),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            isDense: true,
            labelStyle: const TextStyle(fontSize: 12.5, height: 1.15),
            floatingLabelStyle: const TextStyle(fontSize: 12.5, height: 1.1),
            fillColor: _darkMode ? const Color(0xFF0E1727) : const Color(0xFFF8FAFD),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: _darkMode ? Colors.white12 : const Color(0xFFE1E6EF),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          ),
        ),
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: _darkMode ? const Color(0xFF111B2B) : Colors.white,
            surfaceTintColor: Colors.transparent,
            // Keep the app bar compact on narrow phones so the title and
            // action buttons never compete for the same horizontal space.
            titleSpacing: MediaQuery.sizeOf(context).width < 440 ? 8 : 18,
            title: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.school_rounded, color: _blue, size: 28),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ScholarshipHive',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: textColor,
                        ),
                      ),
                      Text(
                        'STUDENT PORTAL',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          letterSpacing: 1.5,
                          color: _darkMode ? Colors.white60 : Colors.blueGrey,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: MediaQuery.sizeOf(context).width < 440
                ? <Widget>[
              IconButton(
                tooltip: 'Go to Home',
                onPressed: _goHome,
                icon: const Icon(Icons.home_outlined),
              ),
              PopupMenuButton<String>(
                tooltip: 'More options',
                onSelected: (value) {
                  if (value == 'theme') {
                    setState(() => _darkMode = !_darkMode);
                  } else if (value == 'logout') {
                    _logout();
                  }
                },
                itemBuilder: (context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: 'theme',
                    child: Row(
                      children: [
                        Icon(_darkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
                        const SizedBox(width: 10),
                        Text(_darkMode ? 'Light mode' : 'Dark mode'),
                      ],
                    ),
                  ),
                  const PopupMenuItem<String>(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout_rounded),
                        SizedBox(width: 10),
                        Text('Logout'),
                      ],
                    ),
                  ),
                ],
              ),
            ]
                : <Widget>[
              IconButton(
                tooltip: 'Go to Home',
                onPressed: _goHome,
                icon: const Icon(Icons.home_outlined),
              ),
              IconButton(
                tooltip: 'Toggle dark mode',
                onPressed: () => setState(() => _darkMode = !_darkMode),
                icon: Icon(_darkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
              ),
              IconButton(
                tooltip: 'Logout',
                onPressed: _logout,
                icon: const Icon(Icons.logout_rounded),
              ),
            ],
          ),
          drawer: MediaQuery.sizeOf(context).width < 960
              ? Drawer(child: _navigationPanel(compact: true))
              : null,
          body: _portalLoading
              ? const Center(child: CircularProgressIndicator())
              : LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 960;
              return Row(
                children: [
                  if (wide) SizedBox(width: 255, child: _navigationPanel(compact: false)),
                  Expanded(
                    child: Container(
                      color: pageBackground,
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(wide ? 30 : 18, 26, wide ? 30 : 18, 40),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1250),
                            child: _buildPage(textColor),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _navigationPanel({required bool compact}) {
    return Container(
      color: _darkMode ? const Color(0xFF111B2B) : Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (compact)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 16, 8),
                child: Row(
                  children: [
                    const Icon(Icons.school_rounded, color: _blue),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Student Workspace',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.close)),
                  ],
                ),
              )
            else
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 16, 15),
                child: Text(
                  'STUDENT WORKSPACE',
                  style: TextStyle(fontSize: 10, letterSpacing: 1.4, color: Colors.blueGrey, fontWeight: FontWeight.w800),
                ),
              ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(10, 4, 10, 12),
                itemCount: _navItems.length,
                itemBuilder: (context, index) {
                  final item = _navItems[index];
                  final selected = index == _selectedIndex;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: ListTile(
                      dense: true,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      selected: selected,
                      selectedTileColor: const Color(0xFFEAF0FF),
                      leading: Icon(
                        item.icon,
                        size: 21,
                        color: selected ? _blue : (_darkMode ? Colors.white70 : Colors.blueGrey),
                      ),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                          color: selected ? _blue : (_darkMode ? Colors.white : _navy),
                        ),
                      ),
                      onTap: () {
                        setState(() => _selectedIndex = index);
                        if (compact && Navigator.of(context).canPop()) Navigator.of(context).pop();
                      },
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 8, 15, 18),
              child: Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: _darkMode ? const Color(0xFF1B2940) : const Color(0xFFF0F4FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.shield_outlined, color: _blue, size: 21),
                    SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'Your study journey, organised.',
                        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(Color textColor) {
    switch (_selectedIndex) {
      case 1:
        return _documentsPage();
      case 2:
        return _formPage(
          section: 'Admission Tracking',
          title: 'Admission Tracking',
          subtitle: 'Review and maintain the key details and progress of your university admission.',
          fields: _admissionFields,
        );
      case 3:
        return _formPage(
          section: 'Visa Filing',
          title: 'Visa Filing',
          subtitle: 'Keep your visa checklist, financial documents, appointments and decision dates organised.',
          fields: _visaFields,
        );
      case 4:
        return _teamPage();
      default:
        return _dashboard(textColor);
    }
  }

  String _currentStage() {
    final visa = _value('Visa Filing', 'Visa Status (Pending/Received)', fallback: 'Pending');
    final offer = _value('Admission Tracking', 'Application Status (Offer Received/Pending)', fallback: 'Pending');
    final docs = _value('Admission Tracking', 'DOCUMENTS Status', fallback: 'Pending');
    if (visa == 'Received') return 'Visa received';
    if (visa == 'Refused') return 'Visa refused';
    if (visa == 'Under review' || visa == 'Additional documents requested') return 'Visa processing';
    if (offer == 'Offer Received') return 'University offer received';
    if (docs == 'Done') return 'Admission processing';
    return 'Getting started';
  }

  List<Map<String, String>> _journeyStages() => <Map<String, String>>[
    {'title': 'Profile & onboarding', 'description': 'Complete your student and academic details.', 'status': _countFilled(_admissionFields, 'Admission Tracking') >= 4 ? 'Done' : 'In progress'},
    {'title': 'Required documents', 'description': 'Prepare and submit the documents needed for applications.', 'status': _requiredDocuments.every((d) => _value('Documents', d).isNotEmpty) ? 'Done' : 'In progress'},
    {'title': 'University admission', 'description': 'Shortlisting, application submission and offer updates.', 'status': _value('Admission Tracking', 'Application Status (Offer Received/Pending)', fallback: 'Pending') == 'Offer Received' ? 'Done' : 'Upcoming'},
    {'title': 'Visa filing', 'description': 'Checklist, financial documents and embassy appointment.', 'status': _value('Visa Filing', 'Embassy Visa Submission', fallback: 'Not started') == 'Submitted' ? 'Done' : 'Upcoming'},
    {'title': 'Visa decision', 'description': 'Track the final decision and next steps.', 'status': _value('Visa Filing', 'Visa Status (Pending/Received)', fallback: 'Pending') == 'Received' ? 'Done' : 'Upcoming'},
  ];

  Widget _dashboard(Color textColor) {
    final stages = _journeyStages();
    final completed = stages.where((s) => s['status'] == 'Done').length;
    final missingDocs = _requiredDocuments.where((d) => _value('Documents', d).isEmpty).toList();
    final applicationStatus = _value('Admission Tracking', 'Application Status (Offer Received/Pending)', fallback: 'Pending');
    final documentsStatus = missingDocs.isEmpty ? 'Received' : '${missingDocs.length} pending';
    final visaStatus = _value('Visa Filing', 'Visa Status (Pending/Received)', fallback: 'Pending');
    final nextStage = stages.firstWhere((s) => s['status'] != 'Done', orElse: () => stages.last);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _pageHeading(
          'My File',
          'Track your study-abroad journey, required documents and admission or visa progress.',
        ),
        const SizedBox(height: 16),
        if (missingDocs.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4DD),
              border: Border.all(color: const Color(0xFFF2C66D)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.warning_amber_rounded, color: Color(0xFF9A6700), size: 26),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Action required: ${missingDocs.length} document categories pending',
                        style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF8A5200))),
                    const SizedBox(height: 5),
                    const Text('Add the required files in the Required Documents section. These uploads are saved on this device unless your app provides an upload callback.',
                        style: TextStyle(fontSize: 12, height: 1.4, color: Color(0xFF684A13))),
                    const SizedBox(height: 10),
                    Wrap(spacing: 6, runSpacing: 6, children: missingDocs.take(4).map((d) =>
                        Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(7)),
                            child: Text(d, style: const TextStyle(fontSize: 10, color: Color(0xFF8A5200), fontWeight: FontWeight.w600)))).toList()),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: () => setState(() => _selectedIndex = 1),
                      icon: const Icon(Icons.upload_file_outlined, size: 17),
                      label: const Text('Open required documents'),
                    ),
                  ],
                )),
              ],
            ),
          )
        else
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(color: const Color(0xFFE5F8EE), borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [
              Icon(Icons.check_circle_outline, color: Color(0xFF18794E)),
              SizedBox(width: 10),
              Expanded(child: Text('All required document categories have a file recorded.', style: TextStyle(color: Color(0xFF18794E), fontWeight: FontWeight.w600))),
            ]),
          ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1B2C59), Color(0xFF3157D5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('WHERE YOUR FILE IS NOW', style: TextStyle(color: Color(0xFFBFD0FF), fontSize: 10, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            Text(_currentStage(), style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800)),
            const SizedBox(height: 7),
            const Text('Your admission and visa progress, organised in one place.', style: TextStyle(color: Colors.white70, fontSize: 12.5, height: 1.4)),
            const SizedBox(height: 18),
            ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(
                value: completed / stages.length, minHeight: 9, backgroundColor: Colors.white24, color: const Color(0xFF7CE7F2))),
            const SizedBox(height: 8),
            Text('$completed of ${stages.length} journey steps complete', style: const TextStyle(color: Colors.white70, fontSize: 11)),
            const SizedBox(height: 14),
            Wrap(spacing: 9, runSpacing: 9, children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: _blue),
                onPressed: () => setState(() => _selectedIndex = 1),
                icon: const Icon(Icons.folder_open_outlined, size: 18),
                label: const Text('Required documents'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54)),
                onPressed: () => setState(() => _selectedIndex = 2),
                icon: const Icon(Icons.assignment_outlined, size: 18),
                label: const Text('Admission details'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Color(0xFF7CE7F2))),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PmsPortalScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.hub_outlined, size: 18),
                label: const Text('Live PMS Portal'),
              ),
            ]),
          ]),
        ),
        const SizedBox(height: 20),
        _sectionTitle('Application overview', 'A quick summary of your recorded progress.'),
        const SizedBox(height: 10),
        LayoutBuilder(builder: (context, constraints) {
          final width = constraints.maxWidth < 520 ? constraints.maxWidth : 220.0;
          return Wrap(spacing: 12, runSpacing: 12, children: [
            _statCard('Admission status', applicationStatus, Icons.school_outlined, _blue, width: width),
            _statCard('Required documents', documentsStatus, Icons.folder_copy_outlined, _cyan, width: width),
            _statCard('Visa status', visaStatus, Icons.flight_takeoff_rounded, const Color(0xFF8455D8), width: width),
            _statCard('Next step', nextStage['title']!, Icons.flag_outlined, const Color(0xFFD88B23), width: width),
          ]);
        }),
        const SizedBox(height: 22),
        _sectionTitle('Your steps', 'Follow each stage as your application moves forward.'),
        const SizedBox(height: 10),
        ...stages.map((stage) {
          final status = stage['status']!;
          final done = status == 'Done';
          final active = status == 'In progress';
          return Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: _surfaceCard(Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(width: 38, height: 38,
                  decoration: BoxDecoration(color: done ? const Color(0xFFE5F8EE) : const Color(0xFFEAF0FF), borderRadius: BorderRadius.circular(11)),
                  child: Icon(done ? Icons.check_circle_rounded : (active ? Icons.pending_actions_rounded : Icons.circle_outlined),
                      color: done ? const Color(0xFF18794E) : _blue, size: 21)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(stage['title']!, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
                const SizedBox(height: 4),
                Text(stage['description']!, style: const TextStyle(color: Colors.blueGrey, fontSize: 11.5, height: 1.4)),
                const SizedBox(height: 7),
                _statusChip(status),
              ])),
              const Icon(Icons.chevron_right_rounded, color: _blue),
            ])),
          );
        }),
        const SizedBox(height: 16),
        _overviewRow(title: 'Required documents', subtitle: missingDocs.isEmpty ? 'All required document categories have a file recorded.' : 'Pending: ${missingDocs.take(3).join(', ')}${missingDocs.length > 3 ? '…' : ''}',
            icon: Icons.folder_open_outlined, trailing: documentsStatus, onTap: () => setState(() => _selectedIndex = 1)),
        _overviewRow(title: 'Admission tracking', subtitle: 'University, programme, intake and offer status.',
            icon: Icons.assignment_outlined, trailing: applicationStatus, onTap: () => setState(() => _selectedIndex = 2)),
        _overviewRow(title: 'Visa filing', subtitle: 'Checklist, financial documents, appointments and decision date.',
            icon: Icons.flight_takeoff_rounded, trailing: visaStatus, onTap: () => setState(() => _selectedIndex = 3)),
        const SizedBox(height: 12),
        const Text('Privacy note: this version stores portal information on this device. It does not automatically sync with the Processing Team workbook or a remote server.',
            style: TextStyle(fontSize: 11, color: Colors.blueGrey, height: 1.45)),
      ],
    );
  }

  Widget _documentsPage() {
    final uploaded = _requiredDocuments.where((d) => _value('Documents', d).isNotEmpty).length;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _pageHeading('Required Documents', 'Upload and keep track of the documents commonly needed for admission and visa processing.'),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: const Color(0xFFEAF0FF), borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          const Icon(Icons.info_outline_rounded, color: _blue),
          const SizedBox(width: 10),
          Expanded(child: Text('$uploaded of ${_requiredDocuments.length} document categories have a file recorded. Choose PDF, DOC/DOCX, JPG or PNG.')),
        ]),
      ),
      const SizedBox(height: 14),
      _surfaceCard(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Document checklist', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        ..._requiredDocuments.map((document) {
          final saved = _value('Documents', document);
          final isUploaded = saved.isNotEmpty;
          return Container(
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: isUploaded ? const Color(0xFFB7E4CB) : const Color(0xFFE1E6EF)),
              borderRadius: BorderRadius.circular(12),
              color: isUploaded ? const Color(0xFFF2FBF6) : null,
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(isUploaded ? Icons.check_circle_rounded : Icons.description_outlined,
                  color: isUploaded ? const Color(0xFF18794E) : Colors.blueGrey, size: 23),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(document, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 4),
                Text(isUploaded ? saved : 'Not submitted yet', style: TextStyle(fontSize: 11, color: isUploaded ? const Color(0xFF18794E) : Colors.blueGrey), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 6, children: [
                  OutlinedButton.icon(
                    onPressed: () => _pickDocument(document),
                    icon: Icon(isUploaded ? Icons.swap_horiz_rounded : Icons.upload_file_rounded, size: 17),
                    label: Text(isUploaded ? 'Replace file' : 'Choose file'),
                  ),
                  if (isUploaded)
                    TextButton.icon(
                      onPressed: () {
                        _store.saveValues(<String, String>{_key('Documents', document): ''});
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$document removed from the checklist.')));
                      },
                      icon: const Icon(Icons.delete_outline_rounded, size: 17),
                      label: const Text('Remove'),
                    ),
                ]),
              ])),
            ]),
          );
        }),
      ])),
      const SizedBox(height: 12),
      const Text('Important: a filename is recorded locally. Actual server upload requires the app’s upload callback/backend integration.',
          style: TextStyle(fontSize: 11, color: Colors.blueGrey, height: 1.4)),
    ]);
  }

  Future<void> _pickDocument(String category) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png', 'doc', 'docx'],
        withData: false,
      );
      if (result == null || result.files.isEmpty) return;
      final file = result.files.first;
      if (widget.onUploadDocument != null) {
        final uploaded = await widget.onUploadDocument!(category, file);
        if (!uploaded) {
          if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Upload was not completed. Please try again.')));
          return;
        }
      }
      _store.saveValues(<String, String>{
        _key('Documents', category): file.name,
        _key('Documents', '$category path'): file.path ?? '',
      });
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$category recorded successfully.')));
    } catch (error) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not select file: $error')));
    }
  }

  Widget _teamPage() {
    final details = <MapEntry<String, String>>[
      MapEntry('Student name', _resolvedStudentName),
      MapEntry('Email', _resolvedStudentEmail.isEmpty ? 'Not provided' : _resolvedStudentEmail),
      MapEntry('Last degree', _value('Admission Tracking', 'Last Degree', fallback: 'Not provided')),
      MapEntry('GPA', _value('Admission Tracking', 'GPA', fallback: 'Not provided')),
      MapEntry('Intake', _value('Admission Tracking', 'Intake', fallback: 'Not provided')),
      MapEntry('Applied for', _value('Admission Tracking', 'Applied For', fallback: 'Not provided')),
      MapEntry('Course name', _value('Admission Tracking', 'Course Name', fallback: 'Not provided')),
      MapEntry('IELTS', _value('Admission Tracking', 'IELTS', fallback: 'Not provided')),
      MapEntry('Registration date', _value('Admission Tracking', 'Registration Date', fallback: 'Not provided')),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _pageHeading('Your Team & Details', 'Review your saved profile and study application details.'),
      const SizedBox(height: 14),
      _surfaceCard(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Student profile', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        const SizedBox(height: 8),
        ...details.map((item) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 4, child: Text(item.key, style: const TextStyle(color: Colors.blueGrey, fontSize: 12))),
            const SizedBox(width: 10),
            Expanded(flex: 6, child: Text(item.value.isEmpty ? 'Not provided' : item.value, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12))),
          ]),
        )),
        const SizedBox(height: 8),
        FilledButton.icon(onPressed: () => setState(() => _selectedIndex = 2),
            icon: const Icon(Icons.edit_outlined, size: 18), label: const Text('Edit admission details')),
      ])),
      const SizedBox(height: 12),
      _surfaceCard(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Processing team', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
        SizedBox(height: 8),
        Text('Your assigned counselor and processing officer will be displayed here when the app is connected to the processing backend.',
            style: TextStyle(color: Colors.blueGrey, fontSize: 12, height: 1.5)),
      ])),
    ]);
  }

  int _countFilled(List<_PortalField> fields, String section) {
    var count = 0;
    for (final field in fields) {
      if (field.readOnly && field.label == 'Email Id') continue;
      if (_value(section, field.label).trim().isNotEmpty) count++;
    }
    return count;
  }

  Widget _formPage({
    required String section,
    required String title,
    required String subtitle,
    required List<_PortalField> fields,
  }) {
    final controllers = <String, TextEditingController>{};
    for (final field in fields) {
      final key = _key(section, field.label);
      final fallback = _defaultForField(section, field.label);
      controllers[field.label] = _controllers.putIfAbsent(
        key,
            () => TextEditingController(text: _value(section, field.label, fallback: fallback)),
      );
      if (controllers[field.label]!.text.isEmpty && fallback.isNotEmpty) {
        controllers[field.label]!.text = fallback;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _pageHeading(title, subtitle),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(color: const Color(0xFFEAF0FF), borderRadius: BorderRadius.circular(12)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline_rounded, color: _blue),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  section == 'Admission Tracking'
                      ? 'Use this form to record admission and document progress. Passwords, internal refund notes and confidential processing remarks are intentionally not shown.'
                      : 'Use this form to record visa checklist, financial-document, appointment and decision information. Internal staff monitoring and private team remarks are not shown.',
                  style: const TextStyle(fontSize: 11.5, height: 1.4, color: Color(0xFF30456F)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _surfaceCard(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth > 720 ? 2 : 1;
                  final itemWidth = columns == 2 ? (constraints.maxWidth - 16) / 2 : constraints.maxWidth;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 14,
                    children: fields.map((field) {
                      return SizedBox(
                        width: itemWidth,
                        child: _fieldWidget(field, controllers[field.label]!),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () {
                      final updates = <String, String>{};
                      for (final field in fields) {
                        if (field.readOnly) continue;
                        updates[_key(section, field.label)] = controllers[field.label]!.text.trim();
                      }
                      _store.saveValues(updates);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$title saved on this device.')),
                      );
                    },
                    icon: const Icon(Icons.save_outlined, size: 18),
                    label: const Text('Save changes'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _selectedIndex = 0),
                    icon: const Icon(Icons.dashboard_outlined, size: 18),
                    label: const Text('Back to dashboard'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Date fields use YYYY-MM-DD. Save your changes before leaving this section.',
                style: TextStyle(fontSize: 11, color: Colors.blueGrey, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _defaultForField(String section, String label) {
    if (section == 'Admission Tracking') {
      if (label == 'Student Name') return _resolvedStudentName;
      if (label == 'Email Id') return _resolvedStudentEmail;
      if (label == 'DOCUMENTS Status') return 'Pending';
      if (label == 'Application Status (Offer Received/Pending)') return 'Pending';
      if (label == 'Enrollement Summary Status') return 'Pending';
    }
    if (section == 'Visa Filing') {
      if (label == 'Visa Checklist Shared' ||
          label == 'Financial Documents Received and Verified' ||
          label == 'CIMEA/DoV Received' ||
          label == 'Health Insurance Purchased' ||
          label == 'Appointment Status' ||
          label == 'Visa Status (Pending/Received)') {
        return 'Pending';
      }
      if (label == 'Embassy Visa Submission' || label == 'Flight Booking/Hotel Reservations' || label == 'Visa Form Filled by Processor or Client') return 'Not started';
    }
    return '';
  }

  Widget _fieldWidget(_PortalField field, TextEditingController controller) {
    // Long Visa Filing labels and dropdown values must fit on small phones.
    // A two-line label preserves readability; selected dropdown values stay
    // on one ellipsized line so their internal Row/Column cannot overflow.
    final labelWidget = Text(
      field.label,
      maxLines: 2,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontSize: 12.5, height: 1.15),
    );

    final decoration = InputDecoration(
      label: labelWidget,
      hintText: field.hint,
      isDense: true,
      alignLabelWithHint: field.maxLines > 1,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      suffixIcon: field.readOnly ? const Icon(Icons.lock_outline, size: 17) : null,
    );

    if (field.options != null) {
      final options = field.options!;
      final current = options.contains(controller.text) ? controller.text : null;
      return DropdownButtonFormField<String>(
        value: current,
        isExpanded: true,
        isDense: true,
        itemHeight: null,
        menuMaxHeight: MediaQuery.sizeOf(context).height * 0.55,
        decoration: decoration,
        selectedItemBuilder: (context) => options.map((option) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Text(
              option,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          );
        }).toList(),
        items: options.map((option) {
          return DropdownMenuItem<String>(
            value: option,
            child: SizedBox(
              width: double.infinity,
              child: Text(
                option,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        }).toList(),
        onChanged: field.readOnly ? null : (value) => controller.text = value ?? '',
      );
    }

    return TextField(
      controller: controller,
      readOnly: field.readOnly,
      keyboardType: field.keyboardType,
      minLines: field.maxLines > 1 ? field.maxLines : 1,
      maxLines: field.maxLines,
      textAlignVertical: field.maxLines > 1 ? TextAlignVertical.top : TextAlignVertical.center,
      decoration: decoration,
    );
  }

  Widget _pageHeading(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        softWrap: true,
        style: TextStyle(
          fontSize: MediaQuery.sizeOf(context).width < 360 ? 22 : 25,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
      const SizedBox(height: 6),
      Text(subtitle, style: const TextStyle(fontSize: 12.5, color: Colors.blueGrey, height: 1.45)),
    ],
  );

  Widget _sectionTitle(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
      const SizedBox(height: 3),
      Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.blueGrey, height: 1.35)),
    ],
  );

  Widget _surfaceCard(Widget child) => Card(
    child: Padding(padding: const EdgeInsets.all(18), child: child),
  );

  Widget _statCard(
      String label,
      String value,
      IconData icon,
      Color color, {
        required double width,
      }) {
    return SizedBox(
      width: width,
      child: _surfaceCard(
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    value.isEmpty ? 'Not set' : value,
                    maxLines: 2,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    softWrap: true,
                    style: const TextStyle(fontSize: 11, color: Colors.blueGrey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _overviewRow({
    required String title,
    required String subtitle,
    required IconData icon,
    required String trailing,
    required VoidCallback onTap,
  }) {
    final status = trailing.isEmpty ? 'Pending' : trailing;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 600;
          return Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                child: compact
                    ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF0FF),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(icon, color: _blue, size: 23),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                softWrap: true,
                                style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                subtitle,
                                softWrap: true,
                                style: const TextStyle(fontSize: 11.5, color: Colors.blueGrey, height: 1.35),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right_rounded, color: _blue, size: 22),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: _statusChip(status),
                    ),
                  ],
                )
                    : Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF0FF),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(icon, color: _blue, size: 23),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, softWrap: true, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          Text(subtitle, maxLines: 3, softWrap: true, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, color: Colors.blueGrey, height: 1.35)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 140),
                      child: _statusChip(status),
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.chevron_right_rounded, color: _blue, size: 22),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _statusChip(String status) {
    final lower = status.toLowerCase();
    final success = lower == 'done' ||
        lower == 'received' ||
        lower == 'verified' ||
        lower == 'offer received' ||
        lower == 'submitted' ||
        lower == 'booked' ||
        lower == 'yes';
    final warning = lower.contains('refused') || lower.contains('reject') || lower.contains('missing');
    final bg = success
        ? const Color(0xFFE5F8EE)
        : warning
        ? const Color(0xFFFFE9E6)
        : const Color(0xFFFFF2DB);
    final fg = success
        ? const Color(0xFF18794E)
        : warning
        ? const Color(0xFFB42318)
        : const Color(0xFF9A6700);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(status, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: fg, fontSize: 9.5, fontWeight: FontWeight.w800)),
    );
  }
}

class _PortalNavItem {
  const _PortalNavItem(this.title, this.icon);
  final String title;
  final IconData icon;
}

class _PortalField {
  const _PortalField(
      this.label, {
        this.hint,
        this.maxLines = 1,
        this.keyboardType = TextInputType.text,
        this.options,
        this.readOnly = false,
      });

  final String label;
  final String? hint;
  final int maxLines;
  final TextInputType keyboardType;
  final List<String>? options;
  final bool readOnly;
}