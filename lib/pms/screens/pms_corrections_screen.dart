import 'package:flutter/material.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';

class PmsCorrectionsScreen extends StatefulWidget {
  const PmsCorrectionsScreen({super.key});

  @override
  State<PmsCorrectionsScreen> createState() => _PmsCorrectionsScreenState();
}

class _PmsCorrectionsScreenState extends State<PmsCorrectionsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = false;

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _green => const Color(0xFF10B981);
  Color get _amber => const Color(0xFFF59E0B);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _isLoading = true);
    await PmsService.instance.fetchCorrections();
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final user = PmsService.instance.currentUser;
    final corrections = PmsService.instance.corrections;

    final pending = corrections.where((c) => c.isPending).toList();
    final approved = corrections.where((c) => c.isApproved).toList();
    final rejected = corrections.where((c) => c.isRejected).toList();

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
          'Student Record Corrections',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
        ),
        actions: [
          IconButton(
            tooltip: 'New Correction',
            icon: Icon(Icons.add_circle_outline_rounded, color: _primary),
            onPressed: () => _openNewCorrectionDialog(context),
          ),
          IconButton(
            tooltip: 'Refresh',
            icon: Icon(Icons.refresh_rounded, color: _primary),
            onPressed: _load,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: _primary,
          unselectedLabelColor: _textSecondary,
          indicatorColor: _primary,
          tabs: [
            Tab(text: 'Pending (${pending.length})'),
            Tab(text: 'Approved (${approved.length})'),
            Tab(text: 'Rejected (${rejected.length})'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: _primary))
          : TabBarView(
              controller: _tabController,
              children: [
                _buildList(pending, user?.isAdmin == true),
                _buildList(approved, false),
                _buildList(rejected, false),
              ],
            ),
    );
  }

  Widget _buildList(List<PmsCorrectionRequest> items, bool canReview) {
    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle_outline_rounded, size: 48, color: _textSecondary),
              const SizedBox(height: 12),
              Text('No correction requests in this section', style: TextStyle(color: _textSecondary, fontSize: 13)),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, idx) {
        final c = items[idx];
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      c.studentName,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: _textPrimary),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: c.isPending
                          ? _amber.withOpacity(0.15)
                          : (c.isApproved ? _green.withOpacity(0.15) : Colors.red.withOpacity(0.15)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      c.status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: c.isPending ? _amber : (c.isApproved ? _green : Colors.red),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Requested by ${c.requestedByName} · ${c.createdAt}',
                style: TextStyle(fontSize: 11, color: _textSecondary),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _isDark ? const Color(0xFF131D38) : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Field: ${c.fieldName}',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _primary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'New Value: ${c.newValue}',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: _textPrimary),
                    ),
                    if (c.reason.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Reason: ${c.reason}',
                        style: TextStyle(fontSize: 11.5, color: _textSecondary),
                      ),
                    ],
                  ],
                ),
              ),
              if (canReview && c.isPending) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      ),
                      onPressed: () => _handleReview(c.id, false),
                      child: const Text('Reject', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        elevation: 0,
                      ),
                      onPressed: () => _handleReview(c.id, true),
                      child: const Text('Approve & Apply', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleReview(int id, bool approve) async {
    final notesCtrl = TextEditingController();
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardBg,
        title: Text(approve ? 'Approve Correction?' : 'Reject Correction?',
            style: TextStyle(color: _textPrimary, fontWeight: FontWeight.w800)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              approve
                  ? 'Approving will immediately update the student record in the central database.'
                  : 'Rejecting will decline this change request.',
              style: TextStyle(color: _textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: notesCtrl,
              style: TextStyle(color: _textPrimary),
              decoration: InputDecoration(
                labelText: 'Reviewer Notes (Optional)',
                labelStyle: TextStyle(color: _textSecondary),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Cancel', style: TextStyle(color: _textSecondary))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: approve ? _green : Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(approve ? 'Approve' : 'Reject', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await PmsService.instance.reviewCorrection(
        correctionId: id,
        approve: approve,
        notes: notesCtrl.text.trim(),
      );
      _load();
    }
  }

  void _openNewCorrectionDialog(BuildContext context) {
    final students = PmsService.instance.students;
    PmsStudent? selectedStudent = students.isNotEmpty ? students.first : null;
    final fieldCtrl = TextEditingController(text: 'name');
    final valCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: _cardBg,
          title: Text('New Correction Request', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.w800)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  value: selectedStudent?.id,
                  dropdownColor: _cardBg,
                  style: TextStyle(color: _textPrimary, fontSize: 13),
                  decoration: InputDecoration(labelText: 'Student', labelStyle: TextStyle(color: _textSecondary)),
                  items: students.take(40).map((s) {
                    return DropdownMenuItem<int>(
                      value: s.id,
                      child: Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setDialogState(() {
                      selectedStudent = students.firstWhere((s) => s.id == val);
                    });
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: fieldCtrl.text,
                  dropdownColor: _cardBg,
                  style: TextStyle(color: _textPrimary, fontSize: 13),
                  decoration: InputDecoration(labelText: 'Field to Correct', labelStyle: TextStyle(color: _textSecondary)),
                  items: const [
                    DropdownMenuItem(value: 'name', child: Text('Student Name')),
                    DropdownMenuItem(value: 'counselor', child: Text('Counselor')),
                    DropdownMenuItem(value: 'portal_id', child: Text('ID Card / Portal ID')),
                    DropdownMenuItem(value: 'intake', child: Text('Intake')),
                    DropdownMenuItem(value: 'refund', child: Text('Refund Status')),
                    DropdownMenuItem(value: 'email', child: Text('Email')),
                    DropdownMenuItem(value: 'remarks', child: Text('Remarks')),
                  ],
                  onChanged: (v) => fieldCtrl.text = v ?? 'name',
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: valCtrl,
                  style: TextStyle(color: _textPrimary),
                  decoration: InputDecoration(labelText: 'Corrected Value', labelStyle: TextStyle(color: _textSecondary)),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: reasonCtrl,
                  style: TextStyle(color: _textPrimary),
                  decoration: InputDecoration(labelText: 'Reason', labelStyle: TextStyle(color: _textSecondary)),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Cancel', style: TextStyle(color: _textSecondary))),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: _primary),
              onPressed: () async {
                if (selectedStudent == null || valCtrl.text.isEmpty) return;
                Navigator.pop(ctx);
                await PmsService.instance.submitCorrection(
                  studentId: selectedStudent!.id,
                  fieldName: fieldCtrl.text,
                  newValue: valCtrl.text.trim(),
                  reason: reasonCtrl.text.trim(),
                );
                _load();
              },
              child: const Text('Submit', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
