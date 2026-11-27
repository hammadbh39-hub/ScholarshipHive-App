import 'package:flutter/material.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';

class PmsOfficerAssignmentScreen extends StatefulWidget {
  const PmsOfficerAssignmentScreen({super.key});

  @override
  State<PmsOfficerAssignmentScreen> createState() => _PmsOfficerAssignmentScreenState();
}

class _PmsOfficerAssignmentScreenState extends State<PmsOfficerAssignmentScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';
  PmsStudent? _selectedStudent;
  int? _selectedFeOfficerId;
  int? _selectedBeOfficerId;
  bool _isSaving = false;

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _amber => const Color(0xFFF59E0B);
  Color get _purple => const Color(0xFF8B5CF6);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  // Available officers
  final List<Map<String, dynamic>> _feOfficers = [
    {'id': 510, 'name': 'Nimra (Front End)'},
    {'id': 511, 'name': 'Mujassam (Front End)'},
  ];

  final List<Map<String, dynamic>> _beOfficers = [
    {'id': 2, 'name': 'Minahil (Back End)'},
    {'id': 3, 'name': 'Sehrish (Back End)'},
    {'id': 4, 'name': 'Farwa (Back End)'},
  ];

  @override
  void initState() {
    super.initState();
    PmsService.instance.fetchStudents();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSaveAssignment() async {
    if (_selectedStudent == null) return;
    setState(() => _isSaving = true);

    final success = await PmsService.instance.assignOfficer(
      studentId: _selectedStudent!.id,
      frontendOfficerId: _selectedFeOfficerId,
      backendOfficerId: _selectedBeOfficerId,
    );

    if (mounted) {
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success ? 'Officer assignment saved & synced successfully!' : 'Assignment updated locally.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = PmsService.instance;
    final students = service.students;
    final officers = service.officers;

    final filteredStudents = _query.isEmpty
        ? students
        : students.where((s) {
            final q = _query.toLowerCase();
            return s.name.toLowerCase().contains(q) ||
                s.portalId.toLowerCase().contains(q) ||
                s.counselor.toLowerCase().contains(q);
          }).toList();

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
        title: Text(
          'Officer Workload & Assignments',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Workload distribution card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Team Workload Distribution',
                        style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: _textPrimary),
                      ),
                      Text(
                        '${students.length} Total Students',
                        style: TextStyle(fontSize: 11.5, color: _textSecondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (officers.isEmpty)
                    const Text('Loading officers summary...')
                  else
                    ...officers.map((o) {
                      final isFe = o.department.toLowerCase() == 'frontend';
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      isFe ? Icons.group_work_rounded : Icons.terminal_rounded,
                                      size: 14,
                                      color: isFe ? _amber : _primary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${o.name} (${isFe ? "Front End" : "Back End"})',
                                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _textPrimary),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${o.studentCount} students (${o.workloadPct}%)',
                                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _primary),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(5),
                              child: LinearProgressIndicator(
                                value: (o.workloadPct / 100).clamp(0.0, 1.0),
                                backgroundColor: _border,
                                color: isFe ? _amber : _primary,
                                minHeight: 6,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Assign / Reassign form
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Assign or Reassign Student',
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: _textPrimary),
                  ),
                  const SizedBox(height: 12),

                  // Search student to assign
                  TextField(
                    controller: _searchCtrl,
                    onChanged: (val) => setState(() => _query = val.trim()),
                    style: TextStyle(color: _textPrimary, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search student name or ID...',
                      hintStyle: TextStyle(color: _textSecondary.withOpacity(0.7)),
                      prefixIcon: Icon(Icons.search, size: 18, color: _primary),
                      filled: true,
                      fillColor: _isDark ? const Color(0xFF131D38) : const Color(0xFFF1F5F9),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: _border)),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Student Selection Dropdown / Selector
                  DropdownButtonFormField<int>(
                    value: _selectedStudent?.id,
                    dropdownColor: _cardBg,
                    style: TextStyle(color: _textPrimary, fontSize: 13),
                    decoration: InputDecoration(
                      labelText: 'Selected Student',
                      labelStyle: TextStyle(color: _textSecondary),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    items: filteredStudents.take(30).map((s) {
                      return DropdownMenuItem<int>(
                        value: s.id,
                        child: Text('${s.name} (SR #${s.sheetSr})', maxLines: 1, overflow: TextOverflow.ellipsis),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedStudent = students.firstWhere((s) => s.id == val);
                          _selectedFeOfficerId = _selectedStudent?.frontendOfficerId;
                          _selectedBeOfficerId = _selectedStudent?.officerId;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 14),

                  // Front-End Officer Picker
                  DropdownButtonFormField<int>(
                    value: _selectedFeOfficerId,
                    dropdownColor: _cardBg,
                    style: TextStyle(color: _textPrimary, fontSize: 13),
                    decoration: InputDecoration(
                      labelText: 'Front-End Processing Officer',
                      labelStyle: TextStyle(color: _textSecondary),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    items: [
                      const DropdownMenuItem<int>(value: null, child: Text('Unassigned')),
                      ..._feOfficers.map((o) => DropdownMenuItem<int>(value: o['id'] as int, child: Text(o['name'] as String))),
                    ],
                    onChanged: (val) => setState(() => _selectedFeOfficerId = val),
                  ),
                  const SizedBox(height: 14),

                  // Back-End Officer Picker
                  DropdownButtonFormField<int>(
                    value: _selectedBeOfficerId,
                    dropdownColor: _cardBg,
                    style: TextStyle(color: _textPrimary, fontSize: 13),
                    decoration: InputDecoration(
                      labelText: 'Back-End Processing Officer',
                      labelStyle: TextStyle(color: _textSecondary),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    items: [
                      const DropdownMenuItem<int>(value: null, child: Text('Unassigned')),
                      ..._beOfficers.map((o) => DropdownMenuItem<int>(value: o['id'] as int, child: Text(o['name'] as String))),
                    ],
                    onChanged: (val) => setState(() => _selectedBeOfficerId = val),
                  ),
                  const SizedBox(height: 20),

                  // Save button
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: _isDark ? const Color(0xFF050816) : Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: (_selectedStudent == null || _isSaving) ? null : _handleSaveAssignment,
                      child: _isSaving
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('Save & Apply Assignment', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
