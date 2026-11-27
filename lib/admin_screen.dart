import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ScholarshipHive PMS Admin Screen
///
/// Frontend-only starter:
/// - Local demo student records (not saved to a server)
/// - CSV import and manual add/edit
/// - Search, status filters, student details and document attachment names
/// - Screen-level light/dark toggle
///
/// Later connect the actions to your authenticated backend/Firebase service.
class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  bool _isDark = false;
  int _selectedNav = 0;
  String _query = '';
  String _statusFilter = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<_PmsStudent> _students = [
    _PmsStudent(
      id: 'PMS-1001',
      name: 'Ahmed Ali',
      email: 'ahmed@example.com',
      phone: '+92 300 1234567',
      country: 'Canada',
      program: 'Undergraduate',
      status: 'In Review',
      documents: ['Passport.pdf', 'Transcript.pdf'],
      username: 'ahmed.pms1001',
    ),
    _PmsStudent(
      id: 'PMS-1002',
      name: 'Sara Khan',
      email: 'sara@example.com',
      phone: '+92 301 2345678',
      country: 'Austria',
      program: 'Masters',
      status: 'Documents Required',
      documents: ['Passport.pdf'],
      username: 'sara.pms1002',
    ),
    _PmsStudent(
      id: 'PMS-1003',
      name: 'Usman Raza',
      email: 'usman@example.com',
      phone: '+92 302 3456789',
      country: 'Germany',
      program: 'Undergraduate',
      status: 'Completed',
      documents: ['Passport.pdf', 'Transcript.pdf', 'CV.pdf'],
      username: 'usman.pms1003',
    ),
    _PmsStudent(
      id: 'PMS-1004',
      name: 'Ayesha Noor',
      email: 'ayesha@example.com',
      phone: '+92 303 4567890',
      country: 'Canada',
      program: 'Masters',
      status: 'Pending',
      documents: [],
      username: 'ayesha.pms1004',
    ),
  ];

  Color get _background => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _surface => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _text => _isDark ? const Color(0xFFF3F6FF) : const Color(0xFF172033);
  Color get _muted => _isDark ? const Color(0xFF9AA8C7) : const Color(0xFF68758B);
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _border => _isDark ? const Color(0xFF26324D) : const Color(0xFFE4EAF2);
  Color get _purple => _isDark ? const Color(0xFF8B5CF6) : const Color(0xFF7C3AED);

  static const String _storageKey = 'scholarshiphive_pms_students_v1';
  bool _loadingStudents = true;

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  Future<void> _loadStudents() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw != null) {
        final decoded = jsonDecode(raw) as List<dynamic>;
        final loaded = decoded.map((item) {
          final m = Map<String, dynamic>.from(item as Map);
          return _PmsStudent(
            id: m['id']?.toString() ?? '', name: m['name']?.toString() ?? '',
            email: m['email']?.toString() ?? '', phone: m['phone']?.toString() ?? '',
            country: m['country']?.toString() ?? '', program: m['program']?.toString() ?? '',
            status: m['status']?.toString() ?? 'Pending',
            documents: (m['documents'] as List<dynamic>? ?? []).map((v) => v.toString()).toList(),
            username: m['username']?.toString() ?? '',
          );
        }).toList();
        _students..clear()..addAll(loaded);
      }
    } catch (e) {
      debugPrint('Could not load local PMS students: $e');
    } finally {
      if (mounted) setState(() => _loadingStudents = false);
    }
  }

  Future<void> _saveStudents() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _students.map((s) => {
      'id': s.id, 'name': s.name, 'email': s.email, 'phone': s.phone,
      'country': s.country, 'program': s.program, 'status': s.status,
      'documents': s.documents, 'username': s.username,
    }).toList();
    final ok = await prefs.setString(_storageKey, jsonEncode(data));
    if (!ok) throw Exception('Device storage did not confirm the save.');
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_PmsStudent> get _filteredStudents {
    final q = _query.trim().toLowerCase();
    return _students.where((s) {
      final matchesQuery = q.isEmpty ||
          s.name.toLowerCase().contains(q) ||
          s.email.toLowerCase().contains(q) ||
          s.id.toLowerCase().contains(q) ||
          s.username.toLowerCase().contains(q);
      final matchesStatus = _statusFilter == 'All' || s.status == _statusFilter;
      return matchesQuery && matchesStatus;
    }).toList();
  }

  int _countStatus(String status) =>
      _students.where((s) => s.status == status).length;

  void _snack(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: error ? const Color(0xFFDC2626) : const Color(0xFF0F766E),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _importCsv() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['csv'],
        withData: true,
      );
      if (result == null || result.files.isEmpty) return;

      final picked = result.files.first;
      final bytes = picked.bytes;
      if (bytes == null) {
        _snack('File bytes could not be read. Please select the CSV again.', error: true);
        return;
      }

      final content = utf8.decode(bytes, allowMalformed: true);
      final rows = _parseCsv(content);
      if (rows.length < 2) {
        _snack('CSV is empty or has no student rows.', error: true);
        return;
      }

      final headers = rows.first.map((e) => e.trim().toLowerCase()).toList();
      int findColumn(List<String> candidates) =>
          headers.indexWhere((h) => candidates.contains(h.replaceAll(' ', '').replaceAll('_', '')));

      final nameIndex = findColumn(['name', 'studentname', 'fullname']);
      final emailIndex = findColumn(['email', 'studentemail', 'emailaddress']);
      final phoneIndex = findColumn(['phone', 'mobile', 'phonenumber', 'contact']);
      final countryIndex = findColumn(['country', 'destinationcountry']);
      final programIndex = findColumn(['program', 'course', 'degree', 'studyprogram']);
      final idIndex = findColumn(['id', 'studentid', 'studentnumber']);
      final statusIndex = findColumn(['status', 'processingstatus']);

      if (nameIndex < 0 || emailIndex < 0) {
        _snack('CSV must contain at least Name and Email columns.', error: true);
        return;
      }

      int added = 0;
      int skipped = 0;
      for (final row in rows.skip(1)) {
        String cell(int index) => index >= 0 && index < row.length ? row[index].trim() : '';
        final name = cell(nameIndex);
        final email = cell(emailIndex);
        if (name.isEmpty || email.isEmpty ||
            _students.any((s) => s.email.toLowerCase() == email.toLowerCase())) {
          skipped++;
          continue;
        }

        final rawId = cell(idIndex);
        final studentId = rawId.isNotEmpty ? rawId : 'PMS-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}-${_students.length + 1}';
        _students.add(_PmsStudent(
          id: studentId,
          name: name,
          email: email,
          phone: cell(phoneIndex),
          country: cell(countryIndex),
          program: cell(programIndex),
          status: _normaliseStatus(cell(statusIndex)),
          documents: [],
          username: _makeUsername(name, studentId),
        ));
        added++;
      }

      if (!mounted) return;
      setState(() {});
      await _saveStudents();
      _snack('Import complete: $added added, $skipped skipped. Saved on this device.');
    } catch (e) {
      _snack('CSV import failed: $e', error: true);
    }
  }

  List<List<String>> _parseCsv(String input) {
    final rows = <List<String>>[];
    final row = <String>[];
    final field = StringBuffer();
    bool quoted = false;
    final text = input.replaceFirst('\uFEFF', '');
    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      if (char == '"') {
        if (quoted && i + 1 < text.length && text[i + 1] == '"') {
          field.write('"');
          i++;
        } else {
          quoted = !quoted;
        }
      } else if (char == ',' && !quoted) {
        row.add(field.toString());
        field.clear();
      } else if ((char == '\n' || char == '\r') && !quoted) {
        if (char == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
        row.add(field.toString());
        field.clear();
        if (row.any((v) => v.trim().isNotEmpty)) rows.add(List<String>.from(row));
        row.clear();
      } else {
        field.write(char);
      }
    }
    if (field.isNotEmpty || row.isNotEmpty) {
      row.add(field.toString());
      if (row.any((v) => v.trim().isNotEmpty)) rows.add(List<String>.from(row));
    }
    return rows;
  }

  String _normaliseStatus(String value) {
    final v = value.trim().toLowerCase();
    if (v.contains('complete') || v == 'approved') return 'Completed';
    if (v.contains('document')) return 'Documents Required';
    if (v.contains('review') || v.contains('process')) return 'In Review';
    return 'Pending';
  }

  String _makeUsername(String name, String id) {
    final clean = name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '.').replaceAll(RegExp(r'^\.+|\.+$'), '');
    return '${clean.isEmpty ? 'student' : clean}.${id.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '')}';
  }

  Future<void> _showStudentForm({_PmsStudent? student}) async {
    final result = await Navigator.of(context).push<Map<String, String>>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _PmsStudentFormPage(
          initial: student == null ? null : {
            'id': student.id, 'name': student.name, 'email': student.email,
            'phone': student.phone, 'country': student.country,
            'program': student.program, 'status': student.status,
          },
          existingEmails: _students
              .where((s) => s.id != student?.id)
              .map((s) => s.email.toLowerCase()).toSet(),
          isDark: _isDark,
        ),
      ),
    );
    if (result == null || !mounted) return;

    try {
      setState(() {
        if (student != null) {
          student
            ..name = result['name']!
            ..email = result['email']!
            ..phone = result['phone']!
            ..country = result['country']!
            ..program = result['program']!
            ..id = result['id']!
            ..status = result['status']!;
          student.username = _makeUsername(student.name, student.id);
        } else {
          _students.insert(0, _PmsStudent(
            id: result['id']!, name: result['name']!, email: result['email']!,
            phone: result['phone']!, country: result['country']!,
            program: result['program']!, status: result['status']!,
            documents: [], username: _makeUsername(result['name']!, result['id']!),
          ));
        }
      });
      await _saveStudents();
      if (!mounted) return;
      _snack(student != null
          ? 'Student updated successfully and saved on this device.'
          : 'Student added successfully and saved on this device.');
    } catch (e) {
      if (!mounted) return;
      _snack('Student is shown, but saving failed: $e', error: true);
    }
  }

  Widget _formField(
      TextEditingController controller,
      String label, {
        IconData? icon,
        TextInputType? keyboard,
        bool requiredField = true,
        String? Function(String?)? validator,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        style: TextStyle(color: _text),
        decoration: _inputDecoration(label, icon),
        validator: validator ?? (value) {
          if (requiredField && (value == null || value.trim().isEmpty)) return '$label is required';
          return null;
        },
      ),
    );
  }

  InputDecoration _inputDecoration(String label, [IconData? icon]) => InputDecoration(
    labelText: label,
    labelStyle: TextStyle(color: _muted),
    prefixIcon: icon == null ? null : Icon(icon, color: _muted, size: 20),
    filled: true,
    fillColor: _isDark ? const Color(0xFF090F20) : const Color(0xFFF8FAFD),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _border)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _border)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _primary, width: 1.5)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFDC2626))),
  );

  Future<void> _attachDocument(_PmsStudent student) async {
    try {
      final result = await FilePicker.platform.pickFiles(withData: true);
      if (result == null || result.files.isEmpty) return;
      setState(() => student.documents.add(result.files.first.name));
      await _saveStudents();
      _snack('Document name saved on this device. Secure upload is not connected yet.');
    } catch (e) {
      _snack('Could not select document: $e', error: true);
    }
  }

  Future<void> _confirmDelete(_PmsStudent student) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _surface,
        title: Text('Delete student?', style: TextStyle(color: _text)),
        content: Text('Remove ${student.name} (${student.id}) from this local demo list?', style: TextStyle(color: _muted)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Cancel', style: TextStyle(color: _muted))),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFDC2626)),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      setState(() => _students.remove(student));
      try {
        await _saveStudents();
        _snack('Student deleted successfully.');
      } catch (e) {
        _snack('Student removed from screen but save failed: $e', error: true);
      }
    }
  }

  void _showStudentDetails(_PmsStudent student) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _surface,
      showDragHandle: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(20, 8, 20, MediaQuery.of(context).viewInsets.bottom + 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [
                  CircleAvatar(backgroundColor: _primary.withOpacity(.15), child: Text(student.name.isEmpty ? '?' : student.name[0].toUpperCase(), style: TextStyle(color: _primary, fontWeight: FontWeight.bold))),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(student.name, style: TextStyle(color: _text, fontSize: 20, fontWeight: FontWeight.w800)),
                    Text(student.id, style: TextStyle(color: _muted)),
                  ])),
                  IconButton(onPressed: () { Navigator.pop(context); _showStudentForm(student: student); }, icon: Icon(Icons.edit_outlined, color: _primary)),
                ]),
                const SizedBox(height: 18),
                _detailLine(Icons.email_outlined, 'Email', student.email),
                _detailLine(Icons.phone_outlined, 'Phone', student.phone.isEmpty ? 'Not provided' : student.phone),
                _detailLine(Icons.public, 'Destination', student.country.isEmpty ? 'Not provided' : student.country),
                _detailLine(Icons.school_outlined, 'Program', student.program.isEmpty ? 'Not provided' : student.program),
                _detailLine(Icons.person_outline, 'Username', student.username),
                _detailLine(Icons.flag_outlined, 'Status', student.status),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(child: Text('Documents (${student.documents.length})', style: TextStyle(color: _text, fontWeight: FontWeight.w800, fontSize: 16))),
                  TextButton.icon(onPressed: () async { await _attachDocument(student); setSheetState(() {}); }, icon: const Icon(Icons.upload_file), label: const Text('Attach')),
                ]),
                if (student.documents.isEmpty)
                  Text('No documents attached yet.', style: TextStyle(color: _muted))
                else
                  ...student.documents.map((d) => ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.description_outlined, color: _primary),
                    title: Text(d, style: TextStyle(color: _text)),
                    trailing: IconButton(
                      tooltip: 'Remove document entry',
                      onPressed: () => setSheetState(() => student.documents.remove(d)),
                      icon: Icon(Icons.close, color: _muted),
                    ),
                  )),
                const SizedBox(height: 8),
                SizedBox(width: double.infinity, child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _snack('Password reset/setup must be connected to your authentication provider.');
                  },
                  icon: const Icon(Icons.lock_reset),
                  label: const Text('Reset / setup password'),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailLine(IconData icon, String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: _muted, size: 19),
      const SizedBox(width: 10),
      SizedBox(width: 105, child: Text(label, style: TextStyle(color: _muted))),
      Expanded(child: Text(value, style: TextStyle(color: _text, fontWeight: FontWeight.w600))),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final theme = _isDark
        ? ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: _background,
      colorScheme: ColorScheme.dark(primary: _primary, secondary: _purple, surface: _surface),
      appBarTheme: AppBarTheme(backgroundColor: _background, foregroundColor: _text),
      dividerColor: _border,
    )
        : ThemeData.light(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: _background,
      colorScheme: ColorScheme.light(primary: _primary, secondary: _purple, surface: _surface),
      appBarTheme: AppBarTheme(backgroundColor: _background, foregroundColor: _text),
      dividerColor: _border,
    );

    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: _background,
        appBar: AppBar(
          elevation: 0,
          titleSpacing: 18,
          title: Row(children: [
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [_primary, _purple]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.school_rounded, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Flexible(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('ScholarshipHive', overflow: TextOverflow.ellipsis, style: TextStyle(color: _text, fontSize: 16, fontWeight: FontWeight.w900)),
              Text('PMS • Admin Console', style: TextStyle(color: _muted, fontSize: 11)),
            ])),
          ]),
          actions: [
            IconButton(
              tooltip: _isDark ? 'Switch to light mode' : 'Switch to dark mode',
              onPressed: () => setState(() => _isDark = !_isDark),
              icon: Icon(_isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, color: _primary),
            ),
            const SizedBox(width: 6),
          ],
        ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 950;
              return Row(
                children: [
                  if (wide) _buildSideNav(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(wide ? 28 : 16),
                      child: _selectedNav == 0
                          ? _buildDashboard(wide)
                          : _selectedNav == 1
                          ? _buildStudentsPage(wide)
                          : _selectedNav == 2
                          ? _buildImportPage()
                          : _buildSettingsPage(),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        drawer: MediaQuery.of(context).size.width < 950 ? Drawer(
          backgroundColor: _surface,
          child: SafeArea(child: Column(children: [
            const SizedBox(height: 16),
            _brandHeader(),
            const SizedBox(height: 16),
            _navTile(0, Icons.dashboard_outlined, 'Dashboard'),
            _navTile(1, Icons.people_alt_outlined, 'Students'),
            _navTile(2, Icons.upload_file_outlined, 'Import CSV / Excel'),
            _navTile(3, Icons.settings_outlined, 'Settings'),
          ])),
        ) : null,
        floatingActionButton: _selectedNav == 1
            ? FloatingActionButton.extended(
          onPressed: () => _showStudentForm(),
          backgroundColor: _primary,
          foregroundColor: _isDark ? const Color(0xFF04111A) : Colors.white,
          icon: const Icon(Icons.person_add_alt_1),
          label: const Text('Add student'),
        )
            : null,
      ),
    );
  }

  Widget _brandHeader() => Padding(
    padding: const EdgeInsets.all(18),
    child: Row(children: [
      Container(
        height: 42, width: 42,
        decoration: BoxDecoration(gradient: LinearGradient(colors: [_primary, _purple]), borderRadius: BorderRadius.circular(13)),
        child: const Icon(Icons.school_rounded, color: Colors.white),
      ),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('ScholarshipHive', style: TextStyle(color: _text, fontWeight: FontWeight.w900)),
        Text('Processing Management', style: TextStyle(color: _muted, fontSize: 11)),
      ])),
    ]),
  );

  Widget _buildSideNav() => Container(
    width: 235,
    decoration: BoxDecoration(color: _surface, border: Border(right: BorderSide(color: _border))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _brandHeader(),
      Padding(padding: const EdgeInsets.fromLTRB(18, 12, 18, 8), child: Text('WORKSPACE', style: TextStyle(color: _muted, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2))),
      _navTile(0, Icons.dashboard_outlined, 'Dashboard'),
      _navTile(1, Icons.people_alt_outlined, 'Students'),
      _navTile(2, Icons.upload_file_outlined, 'Import CSV / Excel'),
      _navTile(3, Icons.settings_outlined, 'Settings'),
      const Spacer(),
      Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: _isDark ? const Color(0xFF111D34) : const Color(0xFFEAF5FF), borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          Icon(Icons.shield_outlined, color: _primary),
          const SizedBox(width: 8),
          Expanded(child: Text('Secure admin workspace', style: TextStyle(color: _text, fontSize: 11, fontWeight: FontWeight.w700))),
        ]),
      ),
    ]),
  );

  Widget _navTile(int index, IconData icon, String label) {
    final selected = _selectedNav == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      child: ListTile(
        dense: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        selected: selected,
        selectedTileColor: _primary.withOpacity(_isDark ? .13 : .09),
        leading: Icon(icon, color: selected ? _primary : _muted, size: 21),
        title: Text(label, style: TextStyle(color: selected ? _primary : _text, fontWeight: selected ? FontWeight.w800 : FontWeight.w600, fontSize: 13)),
        onTap: () {
          setState(() => _selectedNav = index);
          if (MediaQuery.of(context).size.width < 950 && Navigator.canPop(context)) Navigator.pop(context);
        },
      ),
    );
  }

  Widget _buildDashboard(bool wide) {
    final cards = [
      _Metric('Total students', '${_students.length}', Icons.people_alt_outlined, _primary, 'All registered records'),
      _Metric('Pending', '${_countStatus('Pending')}', Icons.hourglass_top_rounded, const Color(0xFFF59E0B), 'Awaiting processing'),
      _Metric('In review', '${_countStatus('In Review')}', Icons.manage_search_rounded, _purple, 'Being reviewed'),
      _Metric('Completed', '${_countStatus('Completed')}', Icons.task_alt_rounded, const Color(0xFF10B981), 'Processing completed'),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _pageHeading('Admin dashboard', 'Manage student records, documents and processing in one place.',
          trailing: FilledButton.icon(
            onPressed: _importCsv,
            style: FilledButton.styleFrom(backgroundColor: _primary, foregroundColor: _isDark ? const Color(0xFF04111A) : Colors.white, padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14)),
            icon: const Icon(Icons.upload_file),
            label: const Text('Import CSV'),
          )),
      const SizedBox(height: 22),
      LayoutBuilder(builder: (context, c) {
        final count = c.maxWidth > 1000 ? 4 : c.maxWidth > 580 ? 2 : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: count, crossAxisSpacing: 14, mainAxisSpacing: 14, mainAxisExtent: 130),
          itemBuilder: (context, index) => _metricCard(cards[index]),
        );
      }),
      const SizedBox(height: 24),
      _sectionCard(
        title: 'Quick actions',
        subtitle: 'Common processing tasks',
        child: Wrap(spacing: 12, runSpacing: 12, children: [
          _quickAction(Icons.person_add_alt_1, 'Add student manually', () => _showStudentForm()),
          _quickAction(Icons.upload_file, 'Upload student CSV', _importCsv),
          _quickAction(Icons.people_alt_outlined, 'View all students', () => setState(() => _selectedNav = 1)),
          _quickAction(Icons.settings_outlined, 'Admin settings', () => setState(() => _selectedNav = 3)),
        ]),
      ),
      const SizedBox(height: 20),
      _sectionCard(
        title: 'Recently added students',
        subtitle: 'Latest records in this session',
        trailing: TextButton(onPressed: () => setState(() => _selectedNav = 1), child: const Text('View all')),
        child: _students.isEmpty
            ? _emptyState('No students yet', 'Import a CSV file or add a student manually.')
            : Column(children: _students.take(5).map((s) => _compactStudent(s)).toList()),
      ),
      const SizedBox(height: 14),
      _notice('Frontend preview', 'This screen currently stores changes in memory only. Connect your authenticated backend before using real student records.', Icons.info_outline),
    ]);
  }

  Widget _buildStudentsPage(bool wide) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _pageHeading('Students', 'Search and manage each student’s personal record.',
          trailing: FilledButton.icon(
            onPressed: () => _showStudentForm(),
            style: FilledButton.styleFrom(backgroundColor: _primary, foregroundColor: _isDark ? const Color(0xFF04111A) : Colors.white),
            icon: const Icon(Icons.person_add_alt_1),
            label: const Text('Add student'),
          )),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: _surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: _border)),
        child: Column(children: [
          Row(children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _query = v),
                style: TextStyle(color: _text),
                decoration: _inputDecoration('Search name, email, ID or username', Icons.search),
              ),
            ),
            const SizedBox(width: 10),
            PopupMenuButton<String>(
              tooltip: 'Filter by status',
              initialValue: _statusFilter,
              onSelected: (v) => setState(() => _statusFilter = v),
              itemBuilder: (_) => ['All', 'Pending', 'In Review', 'Documents Required', 'Completed']
                  .map((v) => PopupMenuItem(value: v, child: Text(v))).toList(),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
                decoration: BoxDecoration(border: Border.all(color: _border), borderRadius: BorderRadius.circular(12)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.filter_list, color: _primary, size: 19),
                  if (wide) ...[const SizedBox(width: 6), Text(_statusFilter, style: TextStyle(color: _text, fontSize: 12))],
                ]),
              ),
            ),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Text('${_filteredStudents.length} records', style: TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w700)),
            const Spacer(),
            TextButton.icon(onPressed: _importCsv, icon: const Icon(Icons.upload_file, size: 18), label: const Text('Import CSV')),
          ]),
        ]),
      ),
      const SizedBox(height: 14),
      if (_filteredStudents.isEmpty)
        _sectionCard(title: 'No matching students', child: _emptyState('No records found', 'Try another search or add a new student.'))
      else if (wide)
        _buildStudentTable()
      else
        ..._filteredStudents.map(_studentCard),
      const SizedBox(height: 70),
    ]);
  }

  Widget _buildStudentTable() => Container(
    decoration: BoxDecoration(color: _surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: _border)),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStatePropertyAll(_isDark ? const Color(0xFF111D34) : const Color(0xFFF1F6FB)),
        columnSpacing: 24,
        columns: const [
          DataColumn(label: Text('STUDENT')),
          DataColumn(label: Text('STUDENT ID')),
          DataColumn(label: Text('COUNTRY')),
          DataColumn(label: Text('STATUS')),
          DataColumn(label: Text('DOCUMENTS')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filteredStudents.map((s) => DataRow(cells: [
          DataCell(SizedBox(width: 190, child: Row(children: [
            CircleAvatar(radius: 17, backgroundColor: _primary.withOpacity(.12), child: Text(s.name.isEmpty ? '?' : s.name[0].toUpperCase(), style: TextStyle(color: _primary, fontWeight: FontWeight.bold))),
            const SizedBox(width: 9),
            Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.name, overflow: TextOverflow.ellipsis, style: TextStyle(color: _text, fontWeight: FontWeight.w800)),
              Text(s.email, overflow: TextOverflow.ellipsis, style: TextStyle(color: _muted, fontSize: 11)),
            ])),
          ])), onTap: () => _showStudentDetails(s)),
          DataCell(Text(s.id, style: TextStyle(color: _text)), onTap: () => _showStudentDetails(s)),
          DataCell(Text(s.country.isEmpty ? '—' : s.country, style: TextStyle(color: _text))),
          DataCell(_statusChip(s.status)),
          DataCell(Text('${s.documents.length}', style: TextStyle(color: _text))),
          DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
            IconButton(tooltip: 'View details', onPressed: () => _showStudentDetails(s), icon: Icon(Icons.visibility_outlined, color: _primary, size: 20)),
            IconButton(tooltip: 'Edit student', onPressed: () => _showStudentForm(student: s), icon: Icon(Icons.edit_outlined, color: _purple, size: 20)),
            IconButton(tooltip: 'Delete student', onPressed: () => _confirmDelete(s), icon: const Icon(Icons.delete_outline, color: Color(0xFFDC2626), size: 20)),
          ])),
        ])).toList(),
      ),
    ),
  );

  Widget _studentCard(_PmsStudent s) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: _surface, border: Border.all(color: _border), borderRadius: BorderRadius.circular(16)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        CircleAvatar(backgroundColor: _primary.withOpacity(.12), child: Text(s.name.isEmpty ? '?' : s.name[0].toUpperCase(), style: TextStyle(color: _primary, fontWeight: FontWeight.bold))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.name, style: TextStyle(color: _text, fontWeight: FontWeight.w800)),
          Text(s.email, style: TextStyle(color: _muted, fontSize: 12)),
        ])),
        PopupMenuButton<String>(
          onSelected: (v) {
            if (v == 'view') _showStudentDetails(s);
            if (v == 'edit') _showStudentForm(student: s);
            if (v == 'delete') _confirmDelete(s);
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'view', child: Text('View details')),
            PopupMenuItem(value: 'edit', child: Text('Edit')),
            PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ]),
      const SizedBox(height: 12),
      Wrap(spacing: 8, runSpacing: 8, children: [
        _smallInfo(Icons.badge_outlined, s.id),
        _smallInfo(Icons.public, s.country.isEmpty ? 'Country not set' : s.country),
        _smallInfo(Icons.description_outlined, '${s.documents.length} documents'),
      ]),
      const SizedBox(height: 10),
      Row(children: [_statusChip(s.status), const Spacer(), TextButton(onPressed: () => _showStudentDetails(s), child: const Text('Open record'))]),
    ]),
  );

  Widget _buildImportPage() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _pageHeading('Import students', 'Bulk import records from a CSV file exported from Excel.'),
    const SizedBox(height: 22),
    Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _primary.withOpacity(.5), width: 1.3),
      ),
      child: Column(children: [
        Container(
          width: 76, height: 76,
          decoration: BoxDecoration(color: _primary.withOpacity(.12), borderRadius: BorderRadius.circular(22)),
          child: Icon(Icons.cloud_upload_outlined, color: _primary, size: 38),
        ),
        const SizedBox(height: 18),
        Text('Upload student CSV', style: TextStyle(color: _text, fontSize: 21, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text('Select a .csv file. Excel files should be saved as CSV UTF-8 first.', textAlign: TextAlign.center, style: TextStyle(color: _muted)),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _importCsv,
          style: FilledButton.styleFrom(backgroundColor: _primary, foregroundColor: _isDark ? const Color(0xFF04111A) : Colors.white, padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15)),
          icon: const Icon(Icons.folder_open),
          label: const Text('Choose CSV file'),
        ),
      ]),
    ),
    const SizedBox(height: 18),
    _sectionCard(title: 'Required CSV columns', subtitle: 'Column names are flexible, but these fields are required.',
        child: Column(children: [
          _columnInfo('Name', 'Required', 'name, student_name or full_name'),
          _columnInfo('Email', 'Required', 'email, student_email or email_address'),
          _columnInfo('Student ID', 'Optional', 'id or student_id'),
          _columnInfo('Phone', 'Optional', 'phone, mobile or contact'),
          _columnInfo('Country', 'Optional', 'country or destination_country'),
          _columnInfo('Program', 'Optional', 'program, course or degree'),
          _columnInfo('Status', 'Optional', 'status or processing_status'),
        ])),
    const SizedBox(height: 16),
    _notice('Import safety', 'Rows with missing names/emails and duplicate email addresses are skipped in this frontend demo. Review the results before connecting production data.', Icons.shield_outlined),
    const SizedBox(height: 16),
    _sectionCard(title: 'Manual entry', subtitle: 'You can also create one student at a time.',
        child: Align(alignment: Alignment.centerLeft, child: FilledButton.icon(onPressed: () => _showStudentForm(), icon: const Icon(Icons.person_add_alt_1), label: const Text('Add student manually')))),
  ]);

  Widget _buildSettingsPage() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    _pageHeading('Settings', 'Admin workspace preferences and integration status.'),
    const SizedBox(height: 20),
    _sectionCard(title: 'Appearance', subtitle: 'Choose how the admin screen looks.',
        child: SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: _isDark,
          onChanged: (v) => setState(() => _isDark = v),
          secondary: Icon(_isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined, color: _primary),
          title: Text('Dark mode', style: TextStyle(color: _text, fontWeight: FontWeight.w700)),
          subtitle: Text('Uses ScholarshipHive-inspired blue and neon-cyan colors.', style: TextStyle(color: _muted)),
        )),
    const SizedBox(height: 16),
    _sectionCard(title: 'Backend integration', subtitle: 'These items need to be connected before production use.',
        child: Column(children: [
          _integrationRow('Authentication', 'Not connected', Icons.lock_outline, const Color(0xFFF59E0B)),
          _integrationRow('Database persistence', 'Not connected', Icons.storage_outlined, const Color(0xFFF59E0B)),
          _integrationRow('Private document storage', 'Not connected', Icons.folder_outlined, const Color(0xFFF59E0B)),
          _integrationRow('Email / password setup', 'Not connected', Icons.mark_email_unread_outlined, const Color(0xFFF59E0B)),
        ])),
    const SizedBox(height: 16),
    _notice('Important', 'Do not use this local demo list for real student data. The next stage should add role-based admin authentication, database rules, private document permissions and audit logs.', Icons.warning_amber_rounded),
  ]);

  Widget _pageHeading(String title, String subtitle, {Widget? trailing}) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(color: _text, fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: -.5)),
        const SizedBox(height: 5),
        Text(subtitle, style: TextStyle(color: _muted, fontSize: 13)),
      ])),
      if (trailing != null) ...[const SizedBox(width: 10), trailing],
    ],
  );

  Widget _metricCard(_Metric metric) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: _surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: _border),
      boxShadow: _isDark ? [BoxShadow(color: metric.color.withOpacity(.06), blurRadius: 22, spreadRadius: 1)] : [],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Row(children: [
        Container(width: 39, height: 39, decoration: BoxDecoration(color: metric.color.withOpacity(.12), borderRadius: BorderRadius.circular(12)), child: Icon(metric.icon, color: metric.color)),
        const Spacer(),
        Icon(Icons.more_horiz, color: _muted),
      ]),
      Text(metric.value, style: TextStyle(color: _text, fontSize: 25, fontWeight: FontWeight.w900)),
      Text(metric.title, style: TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w700)),
    ]),
  );

  Widget _sectionCard({required String title, String? subtitle, Widget? trailing, required Widget child}) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: _surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: _border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: TextStyle(color: _text, fontSize: 16, fontWeight: FontWeight.w900)),
          if (subtitle != null) ...[const SizedBox(height: 4), Text(subtitle, style: TextStyle(color: _muted, fontSize: 12))],
        ])),
        if (trailing != null) trailing,
      ]),
      const SizedBox(height: 16),
      child,
    ]),
  );

  Widget _quickAction(IconData icon, String label, VoidCallback onTap) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(14),
    child: Container(
      width: 205,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: _isDark ? const Color(0xFF101A30) : const Color(0xFFF7FAFE), border: Border.all(color: _border), borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Icon(icon, color: _primary, size: 21),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: TextStyle(color: _text, fontWeight: FontWeight.w700, fontSize: 12))),
        Icon(Icons.arrow_forward_ios, color: _muted, size: 13),
      ]),
    ),
  );

  Widget _compactStudent(_PmsStudent s) => InkWell(
    onTap: () => _showStudentDetails(s),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(children: [
        CircleAvatar(radius: 18, backgroundColor: _primary.withOpacity(.12), child: Text(s.name.isEmpty ? '?' : s.name[0].toUpperCase(), style: TextStyle(color: _primary, fontWeight: FontWeight.bold))),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.name, style: TextStyle(color: _text, fontWeight: FontWeight.w800)),
          Text('${s.id} • ${s.email}', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: _muted, fontSize: 11)),
        ])),
        _statusChip(s.status),
        const SizedBox(width: 4),
        Icon(Icons.chevron_right, color: _muted),
      ]),
    ),
  );

  Widget _statusChip(String status) {
    Color color;
    switch (status) {
      case 'Completed': color = const Color(0xFF10B981); break;
      case 'In Review': color = _purple; break;
      case 'Documents Required': color = const Color(0xFFF59E0B); break;
      default: color = const Color(0xFF64748B);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(30)),
      child: Text(status, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800)),
    );
  }

  Widget _smallInfo(IconData icon, String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
    decoration: BoxDecoration(color: _background, borderRadius: BorderRadius.circular(9)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: _muted),
      const SizedBox(width: 5),
      Text(text, style: TextStyle(color: _muted, fontSize: 11)),
    ]),
  );

  Widget _emptyState(String title, String subtitle) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 22),
    child: Center(child: Column(children: [
      Icon(Icons.inbox_outlined, size: 42, color: _muted),
      const SizedBox(height: 8),
      Text(title, style: TextStyle(color: _text, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(subtitle, textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 12)),
    ])),
  );

  Widget _notice(String title, String body, IconData icon) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: _primary.withOpacity(_isDark ? .08 : .06), border: Border.all(color: _primary.withOpacity(.25)), borderRadius: BorderRadius.circular(14)),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: _primary),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(color: _text, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(body, style: TextStyle(color: _muted, fontSize: 12, height: 1.4)),
      ])),
    ]),
  );

  Widget _columnInfo(String title, String required, String examples) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 2, child: Text(title, style: TextStyle(color: _text, fontWeight: FontWeight.w800))),
      Expanded(flex: 2, child: Text(required, style: TextStyle(color: required == 'Required' ? const Color(0xFFDC2626) : _muted, fontSize: 12))),
      Expanded(flex: 4, child: Text(examples, style: TextStyle(color: _muted, fontSize: 12))),
    ]),
  );

  Widget _integrationRow(String title, String status, IconData icon, Color color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(children: [
      Icon(icon, color: _muted),
      const SizedBox(width: 10),
      Expanded(child: Text(title, style: TextStyle(color: _text, fontWeight: FontWeight.w700))),
      Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(20)), child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800))),
    ]),
  );
}


class _PmsStudentFormPage extends StatefulWidget {
  const _PmsStudentFormPage({required this.initial, required this.existingEmails, required this.isDark});
  final Map<String, String>? initial;
  final Set<String> existingEmails;
  final bool isDark;

  @override
  State<_PmsStudentFormPage> createState() => _PmsStudentFormPageState();
}

class _PmsStudentFormPageState extends State<_PmsStudentFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _country;
  late final TextEditingController _program;
  late final TextEditingController _id;
  late String _status;

  bool get _dark => widget.isDark;
  Color get _bg => _dark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _surface => _dark ? const Color(0xFF0D1326) : Colors.white;
  Color get _text => _dark ? const Color(0xFFF3F6FF) : const Color(0xFF172033);
  Color get _muted => _dark ? const Color(0xFF9AA8C7) : const Color(0xFF68758B);
  Color get _primary => _dark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _border => _dark ? const Color(0xFF26324D) : const Color(0xFFE4EAF2);

  @override
  void initState() {
    super.initState();
    final d = widget.initial;
    _name = TextEditingController(text: d?['name'] ?? '');
    _email = TextEditingController(text: d?['email'] ?? '');
    _phone = TextEditingController(text: d?['phone'] ?? '');
    _country = TextEditingController(text: d?['country'] ?? '');
    _program = TextEditingController(text: d?['program'] ?? '');
    _id = TextEditingController(text: d?['id'] ?? 'PMS-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}');
    _status = d?['status'] ?? 'Pending';
  }

  @override
  void dispose() {
    _name.dispose(); _email.dispose(); _phone.dispose();
    _country.dispose(); _program.dispose(); _id.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label, IconData icon) => InputDecoration(
    labelText: label, labelStyle: TextStyle(color: _muted),
    prefixIcon: Icon(icon, color: _muted, size: 20), filled: true,
    fillColor: _dark ? const Color(0xFF090F20) : const Color(0xFFF8FAFD),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _border)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _border)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _primary, width: 1.5)),
  );

  Widget _field(TextEditingController c, String label, IconData icon, {bool requiredField = true, TextInputType? keyboard, String? Function(String?)? validator}) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: TextFormField(
      controller: c, keyboardType: keyboard, style: TextStyle(color: _text),
      decoration: _dec(label, icon),
      validator: validator ?? (v) => requiredField && (v == null || v.trim().isEmpty) ? '$label is required' : null,
    ),
  );

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(<String, String>{
      'id': _id.text.trim(), 'name': _name.text.trim(), 'email': _email.text.trim(),
      'phone': _phone.text.trim(), 'country': _country.text.trim(),
      'program': _program.text.trim(), 'status': _status,
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _bg,
    appBar: AppBar(
      backgroundColor: _surface, foregroundColor: _text, elevation: 0,
      title: Text(widget.initial == null ? 'Add student' : 'Edit student', style: const TextStyle(fontWeight: FontWeight.w800)),
      leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.of(context).pop()),
    ),
    body: SafeArea(child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 650),
      child: Form(key: _formKey, child: ListView(padding: const EdgeInsets.all(20), children: [
        Text(widget.initial == null ? 'Student information' : 'Update student information', style: TextStyle(color: _text, fontSize: 22, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        Text('Required fields are marked by validation. Records are saved on this device.', style: TextStyle(color: _muted)),
        const SizedBox(height: 22),
        _field(_name, 'Full name', Icons.person_outline),
        _field(_email, 'Email address', Icons.email_outlined, keyboard: TextInputType.emailAddress, validator: (v) {
          if (v == null || v.trim().isEmpty) return 'Email is required';
          if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) return 'Enter a valid email';
          if (widget.existingEmails.contains(v.trim().toLowerCase())) return 'Email already exists';
          return null;
        }),
        _field(_phone, 'Phone number', Icons.phone_outlined, requiredField: false, keyboard: TextInputType.phone),
        _field(_country, 'Destination country', Icons.public, requiredField: false),
        _field(_program, 'Program / degree', Icons.school_outlined, requiredField: false),
        _field(_id, 'Student ID', Icons.badge_outlined),
        DropdownButtonFormField<String>(
          value: _status, decoration: _dec('Processing status', Icons.flag_outlined),
          dropdownColor: _surface, style: TextStyle(color: _text),
          items: const ['Pending', 'In Review', 'Documents Required', 'Completed'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
          onChanged: (v) { if (v != null) setState(() => _status = v); },
        ),
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: _submit, style: FilledButton.styleFrom(backgroundColor: _primary, foregroundColor: _dark ? const Color(0xFF04111A) : Colors.white, padding: const EdgeInsets.symmetric(vertical: 15)), icon: Icon(widget.initial == null ? Icons.person_add_alt_1 : Icons.save_outlined), label: Text(widget.initial == null ? 'Add student' : 'Save changes')),
      ])),
    ))),
  );
}

class _PmsStudent {
  _PmsStudent({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.country,
    required this.program,
    required this.status,
    required this.documents,
    required this.username,
  });

  String id;
  String name;
  String email;
  String phone;
  String country;
  String program;
  String status;
  List<String> documents;
  String username;
}

class _Metric {
  const _Metric(this.title, this.value, this.icon, this.color, this.description);
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String description;
}
