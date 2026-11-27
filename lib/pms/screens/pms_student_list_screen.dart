import 'package:flutter/material.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';
import 'pms_student_detail_screen.dart';

class PmsStudentListScreen extends StatefulWidget {
  final bool initialFocusSearch;
  final String? initialQuery;

  const PmsStudentListScreen({
    super.key,
    this.initialFocusSearch = false,
    this.initialQuery,
  });

  @override
  State<PmsStudentListScreen> createState() => _PmsStudentListScreenState();
}

class _PmsStudentListScreenState extends State<PmsStudentListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  String _searchQuery = '';
  String _selectedOfficer = '';
  String _selectedRefund = '';
  String _selectedNextStep = '';
  int _currentPage = 1;
  bool _isLoading = false;
  List<PmsStudent> _filteredStudents = [];

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null) {
      _searchController.text = widget.initialQuery!;
      _searchQuery = widget.initialQuery!;
    }
    _loadStudents();

    if (widget.initialFocusSearch) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _searchFocusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadStudents() async {
    setState(() => _isLoading = true);
    final results = await PmsService.instance.fetchStudents(
      query: _searchQuery,
      officer: _selectedOfficer,
      refund: _selectedRefund,
      stage: _selectedNextStep,
      page: _currentPage,
    );

    if (mounted) {
      setState(() {
        _filteredStudents = results;
        _isLoading = false;
      });
    }
  }

  void _onSearchChanged(String val) {
    setState(() => _searchQuery = val.trim());
    _loadStudents();
  }

  @override
  Widget build(BuildContext context) {
    final user = PmsService.instance.currentUser;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _cardBg,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user?.isAdmin == true ? 'All Students (250 Records)' : 'Assigned Students',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
            ),
            Text(
              '${_filteredStudents.length} matching students',
              style: TextStyle(fontSize: 11, color: _textSecondary),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: Icon(Icons.refresh_rounded, color: _primary),
            onPressed: _loadStudents,
          ),
          IconButton(
            tooltip: 'Add Student',
            icon: Icon(Icons.person_add_alt_1_rounded, color: _primary),
            onPressed: () => _openAddStudentDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Filter Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            decoration: BoxDecoration(
              color: _cardBg,
              border: Border(bottom: BorderSide(color: _border)),
            ),
            child: Column(
              children: [
                // Search bar
                TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  onChanged: _onSearchChanged,
                  style: TextStyle(color: _textPrimary, fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: 'Search by Name, ID Card Number, Counselor, Email...',
                    hintStyle: TextStyle(color: _textSecondary.withOpacity(0.7), fontSize: 13),
                    prefixIcon: Icon(Icons.search_rounded, color: _primary, size: 20),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              _onSearchChanged('');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: _isDark ? const Color(0xFF131D38) : const Color(0xFFF1F5F9),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: _border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: _border),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All', _selectedOfficer.isEmpty && _selectedRefund.isEmpty, () {
                        setState(() {
                          _selectedOfficer = '';
                          _selectedRefund = '';
                          _selectedNextStep = '';
                        });
                        _loadStudents();
                      }),
                      const SizedBox(width: 6),
                      _buildDropdownFilter(
                        label: 'Officer',
                        currentValue: _selectedOfficer,
                        items: const [
                          {'val': '', 'label': 'All Officers'},
                          {'val': 'nimra', 'label': 'Nimra (FE)'},
                          {'val': 'mujassam', 'label': 'Mujassam (FE)'},
                          {'val': 'minahil', 'label': 'Minahil (BE)'},
                          {'val': 'sehrish', 'label': 'Sehrish (BE)'},
                          {'val': 'farwa', 'label': 'Farwa (BE)'},
                          {'val': 'none', 'label': 'Unassigned'},
                        ],
                        onChanged: (val) {
                          setState(() => _selectedOfficer = val ?? '');
                          _loadStudents();
                        },
                      ),
                      const SizedBox(width: 6),
                      _buildDropdownFilter(
                        label: 'Refund',
                        currentValue: _selectedRefund,
                        items: const [
                          {'val': '', 'label': 'Any Refund'},
                          {'val': '30%', 'label': '30%'},
                          {'val': '50%', 'label': '50%'},
                          {'val': '90%', 'label': '90%'},
                          {'val': 'Non-Refundable', 'label': 'Non-Refundable'},
                        ],
                        onChanged: (val) {
                          setState(() => _selectedRefund = val ?? '');
                          _loadStudents();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Student List View
          Expanded(
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator(color: _primary),
                  )
                : _filteredStudents.isEmpty
                    ? _buildEmptyState()
                    : RefreshIndicator(
                        color: _primary,
                        onRefresh: _loadStudents,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          itemCount: _filteredStudents.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final s = _filteredStudents[index];
                            return _buildStudentCard(context, s);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? _primary : (_isDark ? const Color(0xFF131D38) : const Color(0xFFE2E8F0)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? (_isDark ? const Color(0xFF050816) : Colors.white)
                : _textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownFilter({
    required String label,
    required String currentValue,
    required List<Map<String, String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    final bool isFiltered = currentValue.isNotEmpty;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isFiltered ? _primary.withOpacity(0.15) : (_isDark ? const Color(0xFF131D38) : const Color(0xFFF1F5F9)),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isFiltered ? _primary : _border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentValue,
          isDense: true,
          dropdownColor: _cardBg,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: isFiltered ? _primary : _textSecondary,
          ),
          icon: Icon(Icons.arrow_drop_down, size: 18, color: isFiltered ? _primary : _textSecondary),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item['val'],
              child: Text(item['label']!),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildStudentCard(BuildContext context, PmsStudent s) {
    final offerReceived = s.offer.toLowerCase() == 'yes';
    final visaGranted = s.visa.toLowerCase() == 'granted';

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PmsStudentDetailScreen(studentId: s.id),
          ),
        ).then((_) => _loadStudents());
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isDark ? 0.2 : 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: _primary.withOpacity(0.15),
                  child: Text(
                    s.name.isNotEmpty ? s.name[0].toUpperCase() : 'S',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: _primary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              s.name,
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: _textPrimary,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: _primary.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'SR #${s.sheetSr}',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: _primary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      if (s.portalId.isNotEmpty)
                        Text(
                          'ID / Portal: ${s.portalId}',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _primary),
                        ),
                      Text(
                        'Counselor: ${s.counselor.isNotEmpty ? s.counselor : "Unassigned"} · Branch: ${s.branch.isNotEmpty ? s.branch : "-"}',
                        style: TextStyle(fontSize: 11, color: _textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Officer assignment info
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: _isDark ? const Color(0xFF131D38) : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.badge_outlined, size: 14, color: _textSecondary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'FE: ${s.frontendOfficerName} | BE: ${s.officerName}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _textSecondary),
                    ),
                  ),
                  if (s.refund.isNotEmpty)
                    Text(
                      'Refund: ${s.refund}',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _primary),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Status badges
            Row(
              children: [
                _buildStatusPill(
                  offerReceived ? 'Offer Received' : 'Offer Pending',
                  offerReceived ? const Color(0xFF10B981) : const Color(0xFFF59E0B),
                ),
                const SizedBox(width: 6),
                _buildStatusPill(
                  'Visa: ${s.visa}',
                  visaGranted ? const Color(0xFF8B5CF6) : (s.visa == 'Refused' ? Colors.red : const Color(0xFF64748B)),
                ),
                const Spacer(),
                Text(
                  s.nextStage.isNotEmpty ? s.nextStage : 'File Complete',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _textSecondary),
                ),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios_rounded, size: 11, color: _textSecondary),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusPill(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded, size: 48, color: _textSecondary),
            const SizedBox(height: 14),
            Text(
              'No matching students found',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              'Try clearing search filters or checking the spelling.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: _textSecondary),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primary),
              onPressed: () {
                _searchController.clear();
                _onSearchChanged('');
              },
              child: const Text('Reset Search', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _openAddStudentDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final counselorCtrl = TextEditingController();
    final branchCtrl = TextEditingController(text: 'Lahore');
    final intakeCtrl = TextEditingController(text: '2026/2027');

    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: _cardBg,
        title: Text('Add New Student', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.w800)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                style: TextStyle(color: _textPrimary),
                decoration: InputDecoration(
                  labelText: 'Student Full Name *',
                  labelStyle: TextStyle(color: _textSecondary),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: counselorCtrl,
                style: TextStyle(color: _textPrimary),
                decoration: InputDecoration(
                  labelText: 'Counselor Name',
                  labelStyle: TextStyle(color: _textSecondary),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: branchCtrl,
                style: TextStyle(color: _textPrimary),
                decoration: InputDecoration(
                  labelText: 'Branch',
                  labelStyle: TextStyle(color: _textSecondary),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: intakeCtrl,
                style: TextStyle(color: _textPrimary),
                decoration: InputDecoration(
                  labelText: 'Intake',
                  labelStyle: TextStyle(color: _textSecondary),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text('Cancel', style: TextStyle(color: _textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primary),
            onPressed: () async {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) return;
              Navigator.pop(dialogCtx);
              setState(() => _isLoading = true);

              // Update in service
              await PmsService.instance.updateStudent(
                DateTime.now().millisecondsSinceEpoch ~/ 1000,
                {
                  'name': name,
                  'counselor': counselorCtrl.text.trim(),
                  'branch': branchCtrl.text.trim(),
                  'intake': intakeCtrl.text.trim(),
                },
              );
              _loadStudents();
            },
            child: const Text('Add Student', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
