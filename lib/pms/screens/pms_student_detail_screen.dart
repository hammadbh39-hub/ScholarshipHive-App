import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';
import 'pms_corrections_screen.dart';

class PmsStudentDetailScreen extends StatefulWidget {
  final int studentId;

  const PmsStudentDetailScreen({super.key, required this.studentId});

  @override
  State<PmsStudentDetailScreen> createState() => _PmsStudentDetailScreenState();
}

class _PmsStudentDetailScreenState extends State<PmsStudentDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;
  Map<String, dynamic>? _studentData;
  List<PmsDocument> _documents = [];
  List<Map<String, dynamic>> _stages = [];

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _purple => const Color(0xFF8B5CF6);
  Color get _green => const Color(0xFF10B981);
  Color get _amber => const Color(0xFFF59E0B);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadDetails();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadDetails() async {
    setState(() => _isLoading = true);
    final data = await PmsService.instance.getStudentDetails(widget.studentId);
    if (mounted) {
      setState(() {
        _studentData = data;
        if (data?['documents'] is List) {
          _documents = (data!['documents'] as List)
              .map((d) => PmsDocument.fromJson(Map<String, dynamic>.from(d)))
              .toList();
        }
        if (data?['stages'] is List) {
          _stages = (data!['stages'] as List).map((x) => Map<String, dynamic>.from(x)).toList();
        }
        _isLoading = false;
      });
    }
  }

  Map<String, dynamic> get _st => (_studentData?['student'] as Map<String, dynamic>?) ?? {};

  @override
  Widget build(BuildContext context) {
    final user = PmsService.instance.currentUser;
    final name = _st['name']?.toString() ?? 'Student #${widget.studentId}';
    final portalId = _st['portal_id']?.toString() ?? '';

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: _textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
            ),
            if (portalId.isNotEmpty)
              Text(
                'ID / Portal: $portalId',
                style: TextStyle(fontSize: 11, color: _primary, fontWeight: FontWeight.w700),
              ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Request Correction',
            icon: Icon(Icons.rule_folder_rounded, color: _amber),
            onPressed: () => _openRequestCorrectionDialog(context),
          ),
          IconButton(
            tooltip: 'Edit Profile',
            icon: Icon(Icons.edit_note_rounded, color: _primary),
            onPressed: () => _openEditProfileDialog(context),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: _primary,
          unselectedLabelColor: _textSecondary,
          indicatorColor: _primary,
          labelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
          tabs: const [
            Tab(text: 'Overview & Stages'),
            Tab(text: 'Documents (12)'),
            Tab(text: 'Details & Remarks'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: _primary))
          : TabBarView(
              controller: _tabController,
              children: [
                _buildOverviewTab(),
                _buildDocumentsTab(),
                _buildDetailsTab(),
              ],
            ),
    );
  }

  Widget _buildOverviewTab() {
    final offer = _st['offer']?.toString() ?? 'No';
    final visa = _st['visa']?.toString() ?? 'Pending';
    final feOfficer = _st['frontend_officer_name']?.toString() ?? 'Unassigned';
    final beOfficer = _st['officer_name']?.toString() ?? 'Unassigned';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Officer and status header card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _border),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('Front-End Officer', feOfficer, Icons.badge_outlined),
                    _buildInfoColumn('Back-End Officer', beOfficer, Icons.support_agent_rounded),
                  ],
                ),
                Divider(color: _border, height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInfoColumn('University Offer', offer == 'Yes' ? 'Received' : 'Pending', Icons.school_rounded,
                        color: offer == 'Yes' ? _green : _amber),
                    _buildInfoColumn('Visa Decision', visa, Icons.flight_takeoff_rounded,
                        color: visa == 'Granted' ? _purple : (visa == 'Refused' ? Colors.red : _amber)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // 9 Journey Stages
          Text(
            '9 Admission & Visa Stages',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: _textPrimary),
          ),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _border),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _stages.length,
              separatorBuilder: (_, __) => Divider(color: _border, height: 1),
              itemBuilder: (context, idx) {
                final s = _stages[idx];
                final done = s['done'] == true;
                final name = s['name']?.toString() ?? 'Stage #${idx + 1}';
                final desc = s['description']?.toString() ?? '';

                return ListTile(
                  dense: true,
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundColor: done ? _green.withOpacity(0.18) : _border,
                    child: Icon(
                      done ? Icons.check_rounded : Icons.radio_button_unchecked_rounded,
                      size: 16,
                      color: done ? _green : _textSecondary,
                    ),
                  ),
                  title: Text(
                    name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: done ? FontWeight.w800 : FontWeight.w600,
                      color: done ? _textPrimary : _textSecondary,
                    ),
                  ),
                  subtitle: desc.isNotEmpty ? Text(desc, style: TextStyle(fontSize: 11, color: _textSecondary)) : null,
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: done ? _green.withOpacity(0.14) : _amber.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      done ? 'Completed' : 'Pending',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: done ? _green : _amber,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value, IconData icon, {Color? color}) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color ?? _primary),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 11, color: _textSecondary)),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: color ?? _textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDocumentsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Required Verification Documents',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: _textPrimary),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                foregroundColor: _isDark ? const Color(0xFF050816) : Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                elevation: 0,
              ),
              onPressed: () => _pickAndUploadDocument(context),
              icon: const Icon(Icons.upload_file_rounded, size: 16),
              label: const Text('Upload', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (_documents.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _border),
            ),
            child: Center(
              child: Text(
                '12 standard documents tracked. Tap Upload to attach a file.',
                style: TextStyle(color: _textSecondary, fontSize: 12),
              ),
            ),
          )
        else
          ..._documents.map((doc) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _cardBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _border),
              ),
              child: Row(
                children: [
                  Icon(
                    doc.hasFile ? Icons.file_present_rounded : Icons.pending_actions_rounded,
                    color: doc.hasFile ? _green : _amber,
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          doc.title,
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _textPrimary),
                        ),
                        if (doc.fileName != null)
                          Text(
                            '${doc.fileName} (${doc.fileSizeFormatted})',
                            style: TextStyle(fontSize: 11, color: _primary),
                          )
                        else
                          Text(
                            'Status: ${doc.status}',
                            style: TextStyle(fontSize: 11, color: _textSecondary),
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (doc.hasFile || doc.isReceived) ? _green.withOpacity(0.12) : _amber.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      doc.hasFile ? 'Received' : doc.status,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: (doc.hasFile || doc.isReceived) ? _green : _amber,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildDetailsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildDetailCard('Basics & Onboarding', [
          {'label': 'Counselor', 'value': _st['counselor'] ?? '-'},
          {'label': 'Branch', 'value': _st['branch'] ?? '-'},
          {'label': 'Intake', 'value': _st['intake'] ?? '-'},
          {'label': 'Refund Status', 'value': _st['refund'] ?? '-'},
          {'label': 'Student Email', 'value': _st['email'] ?? '-'},
          {'label': 'Shortlisting Notes', 'value': _st['shortlisting'] ?? '-'},
        ]),
        const SizedBox(height: 14),
        _buildDetailCard('Links & Folders', [
          {'label': 'Google Drive Folder', 'value': _st['drive_link'] ?? '-', 'isUrl': true},
          {'label': 'Meeting / Zoom Link', 'value': _st['meeting_link'] ?? '-', 'isUrl': true},
        ]),
        const SizedBox(height: 14),
        _buildDetailCard('Internal Remarks', [
          {'label': 'Remarks', 'value': _st['remarks'] ?? 'No remarks added yet.'},
        ]),
      ],
    );
  }

  Widget _buildDetailCard(String title, List<Map<String, dynamic>> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: _primary)),
          const SizedBox(height: 10),
          ...items.map((item) {
            final isUrl = item['isUrl'] == true && (item['value']?.toString() ?? '').startsWith('http');
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(
                      item['label']!,
                      style: TextStyle(fontSize: 11.5, color: _textSecondary, fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(
                    child: isUrl
                        ? InkWell(
                            onTap: () async {
                              final u = Uri.tryParse(item['value']!);
                              if (u != null) launchUrl(u, mode: LaunchMode.externalApplication);
                            },
                            child: Text(
                              item['value']!,
                              style: TextStyle(fontSize: 12, color: _primary, decoration: TextDecoration.underline),
                            ),
                          )
                        : Text(
                            item['value']?.toString() ?? '-',
                            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: _textPrimary),
                          ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _openRequestCorrectionDialog(BuildContext context) {
    final fieldCtrl = TextEditingController(text: 'name');
    final valCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardBg,
        title: Text('Request Record Correction', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.w800)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              value: fieldCtrl.text,
              dropdownColor: _cardBg,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(labelText: 'Field to Correct', labelStyle: TextStyle(color: _textSecondary)),
              items: const [
                DropdownMenuItem(value: 'name', child: Text('Student Name')),
                DropdownMenuItem(value: 'counselor', child: Text('Counselor')),
                DropdownMenuItem(value: 'portal_id', child: Text('ID Card / Portal ID')),
                DropdownMenuItem(value: 'intake', child: Text('Intake')),
                DropdownMenuItem(value: 'refund', child: Text('Refund Status')),
                DropdownMenuItem(value: 'remarks', child: Text('Remarks')),
              ],
              onChanged: (v) => fieldCtrl.text = v ?? 'name',
            ),
            const SizedBox(height: 10),
            TextField(
              controller: valCtrl,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(labelText: 'New Corrected Value', labelStyle: TextStyle(color: _textSecondary)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: reasonCtrl,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(labelText: 'Reason for Correction', labelStyle: TextStyle(color: _textSecondary)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: TextStyle(color: _textSecondary))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primary),
            onPressed: () async {
              if (valCtrl.text.isEmpty) return;
              Navigator.pop(ctx);
              await PmsService.instance.submitCorrection(
                studentId: widget.studentId,
                fieldName: fieldCtrl.text,
                newValue: valCtrl.text.trim(),
                reason: reasonCtrl.text.trim(),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Correction request submitted for Admin review')),
              );
            },
            child: const Text('Submit Request', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _openEditProfileDialog(BuildContext context) {
    final counselorCtrl = TextEditingController(text: _st['counselor'] ?? '');
    final intakeCtrl = TextEditingController(text: _st['intake'] ?? '');
    final remarksCtrl = TextEditingController(text: _st['remarks'] ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardBg,
        title: Text('Edit Student Profile', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.w800)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: counselorCtrl,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(labelText: 'Counselor', labelStyle: TextStyle(color: _textSecondary)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: intakeCtrl,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(labelText: 'Intake', labelStyle: TextStyle(color: _textSecondary)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: remarksCtrl,
              maxLines: 2,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(labelText: 'Remarks', labelStyle: TextStyle(color: _textSecondary)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: TextStyle(color: _textSecondary))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primary),
            onPressed: () async {
              Navigator.pop(ctx);
              await PmsService.instance.updateStudent(widget.studentId, {
                'counselor': counselorCtrl.text.trim(),
                'intake': intakeCtrl.text.trim(),
                'remarks': remarksCtrl.text.trim(),
              });
              _loadDetails();
            },
            child: const Text('Save Changes', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _pickAndUploadDocument(BuildContext context) async {
    final res = await FilePicker.platform.pickFiles();
    if (res != null && res.files.single.path != null) {
      final path = res.files.single.path!;
      final success = await PmsService.instance.uploadDocument(
        studentId: widget.studentId,
        filePath: path,
        docIndex: 0, // Defaults to Passport or first pending
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(success ? 'Document uploaded successfully!' : 'Upload failed. Check connection.')),
        );
        _loadDetails();
      }
    }
  }
}
