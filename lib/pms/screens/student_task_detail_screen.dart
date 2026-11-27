import 'package:flutter/material.dart';
import '../models/pms_task_models.dart';
import '../services/pms_service.dart';
import '../services/biometric_service.dart';
import '../../home_screen.dart';

/// Detailed view of an assigned student task.
/// Includes full guidelines, deadline countdown, admin remarks,
/// interactive task submission, and native Android biometric verification.
class StudentTaskDetailScreen extends StatefulWidget {
  final int studentTaskId;

  const StudentTaskDetailScreen({super.key, required this.studentTaskId});

  @override
  State<StudentTaskDetailScreen> createState() => _StudentTaskDetailScreenState();
}

class _StudentTaskDetailScreenState extends State<StudentTaskDetailScreen> {
  bool _isLoading = true;
  bool _isSubmitting = false;
  bool _isBiometricAuthenticating = false;
  Map<String, dynamic>? _taskDetail;
  String _notes = '';
  final TextEditingController _notesController = TextEditingController();

  bool get _isDark => HomeScreen.isDark;
  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0A1929) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF21496E) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _loadTask();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadTask() async {
    setState(() => _isLoading = true);
    final data = await PmsService.instance.fetchTaskDetail(widget.studentTaskId);
    if (mounted) {
      setState(() {
        _taskDetail = data;
        _isLoading = false;
        _notes = data?['student_notes']?.toString() ?? '';
        _notesController.text = _notes;
      });
    }
  }

  PmsStudentTask? get _task => _taskDetail != null ? PmsStudentTask.fromJson(_taskDetail!) : null;

  Future<void> _handleBiometricAuth() async {
    final task = _task;
    if (task == null) return;

    setState(() => _isBiometricAuthenticating = true);

    try {
      final outcome = await PmsBiometricService.instance.authenticateForTask(
        taskTitle: task.title,
        prompt: 'Scan your fingerprint to verify completion of "${task.title}".',
      );

      if (outcome.isSuccess) {
        // Record event in backend
        final currentUser = PmsService.instance.currentUser;
        final studentId = currentUser?.studentId ?? task.studentId;

        final verified = await PmsService.instance.recordBiometricVerification(
          studentTaskId: task.id,
          studentId: studentId,
          method: outcome.method,
          result: 'Verified',
          deviceInfo: 'Android Device (Native BiometricPrompt)',
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(verified
                  ? 'Fingerprint verified successfully!'
                  : 'Biometric recorded. Refreshing task state...'),
              backgroundColor: const Color(0xFF10B981),
            ),
          );
          _loadTask();
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Biometric verification failed: ${outcome.message}'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Biometric error: $e'), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      if (mounted) setState(() => _isBiometricAuthenticating = false);
    }
  }

  Future<void> _submitTask() async {
    final task = _task;
    if (task == null) return;

    if (task.requiresBiometric && !task.isBiometricVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please verify your fingerprint before submitting this task.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardBg,
        title: Text('Submit Task for Review?', style: TextStyle(color: _textPrimary)),
        content: Text(
          'Your processing officer and admin team will review your submission.',
          style: TextStyle(color: _textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _primary),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirm & Submit', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isSubmitting = true);
    final success = await PmsService.instance.submitTask(
      studentTaskId: task.id,
      notes: _notesController.text.trim(),
    );

    if (mounted) {
      setState(() => _isSubmitting = false);
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Task submitted successfully for review!'),
            backgroundColor: Color(0xFF10B981),
          ),
        );
        _loadTask();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to submit task. Please check network connection.'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final task = _task;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        title: Text('Task Details', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: _cardBg,
        elevation: 0.5,
        iconTheme: IconThemeData(color: _textPrimary),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: _primary))
          : task == null
              ? Center(
                  child: Text('Task not found.', style: TextStyle(color: _textSecondary)),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Card
                      _buildHeaderCard(task),
                      const SizedBox(height: 16),

                      // Biometric Verification Module
                      if (task.requiresBiometric) ...[
                        _buildBiometricCard(task),
                        const SizedBox(height: 16),
                      ],

                      // Admin Feedback / Correction Box
                      if (task.adminFeedback.isNotEmpty) ...[
                        _buildFeedbackCard(task),
                        const SizedBox(height: 16),
                      ],

                      // Student Submission Notes Box
                      _buildNotesCard(task),
                      const SizedBox(height: 24),

                      // Action Button
                      _buildActionButton(task),
                      const SizedBox(height: 24),

                      // Audit Logs Card
                      _buildAuditLogsCard(),
                    ],
                  ),
                ),
    );
  }

  Widget _buildHeaderCard(PmsStudentTask task) {
    Color statusColor;
    if (task.isCompleted) {
      statusColor = const Color(0xFF10B981);
    } else if (task.isUnderReview) {
      statusColor = const Color(0xFFF59E0B);
    } else if (task.isCorrectionRequired) {
      statusColor = Colors.redAccent;
    } else {
      statusColor = _primary;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: task.priority == 'High'
                      ? Colors.red.withOpacity(0.12)
                      : (task.priority == 'Normal' ? _primary.withOpacity(0.12) : Colors.grey.withOpacity(0.12)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${task.priority} Priority',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: task.priority == 'High' ? Colors.red : (task.priority == 'Normal' ? _primary : Colors.grey),
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  task.status,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            task.title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _textPrimary),
          ),
          const SizedBox(height: 8),
          Text(
            task.description.isEmpty ? 'No additional description provided.' : task.description,
            style: TextStyle(fontSize: 14, color: _textSecondary, height: 1.4),
          ),
          if (task.instructions.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, size: 15, color: _primary),
                      const SizedBox(width: 6),
                      Text('Admin Instructions', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _primary)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(task.instructions, style: TextStyle(fontSize: 13, color: _textPrimary)),
                ],
              ),
            ),
          ],
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Assigned By', style: TextStyle(fontSize: 11, color: _textSecondary)),
                  const SizedBox(height: 2),
                  Text(task.assignedByName, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textPrimary)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Deadline', style: TextStyle(fontSize: 11, color: _textSecondary)),
                  const SizedBox(height: 2),
                  Text(
                    task.deadline != null ? '${task.deadline!.day}/${task.deadline!.month}/${task.deadline!.year}' : 'None',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: task.isOverdue ? Colors.redAccent : _textPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBiometricCard(PmsStudentTask task) {
    final isVerified = task.isBiometricVerified;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isVerified ? const Color(0xFF10B981).withOpacity(0.08) : Colors.amber.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isVerified ? const Color(0xFF10B981).withOpacity(0.4) : Colors.amber.withOpacity(0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isVerified ? Icons.fingerprint : Icons.lock_outline,
                color: isVerified ? const Color(0xFF10B981) : Colors.amber[800],
                size: 28,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Biometric Verification Required',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: isVerified ? const Color(0xFF10B981) : Colors.amber[900],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isVerified
                          ? 'Fingerprint authenticated and recorded in audit log.'
                          : 'You must scan your thumb/fingerprint before submitting this task.',
                      style: TextStyle(fontSize: 12, color: _textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!isVerified) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B72B9),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: _isBiometricAuthenticating ? null : _handleBiometricAuth,
                icon: _isBiometricAuthenticating
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.fingerprint, color: Colors.white),
                label: Text(
                  _isBiometricAuthenticating ? 'Scanning...' : 'Verify Thumbprint / Fingerprint Now',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFeedbackCard(PmsStudentTask task) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.announcement_outlined, size: 18, color: Colors.amber),
              SizedBox(width: 6),
              Text('Officer / Admin Remarks:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
            ],
          ),
          const SizedBox(height: 6),
          Text(task.adminFeedback, style: TextStyle(fontSize: 13, color: _textPrimary)),
        ],
      ),
    );
  }

  Widget _buildNotesCard(PmsStudentTask task) {
    final canEdit = !task.isCompleted && !task.isUnderReview;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Submission Notes', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _textPrimary)),
          const SizedBox(height: 8),
          TextField(
            controller: _notesController,
            enabled: canEdit,
            maxLines: 3,
            style: TextStyle(color: _textPrimary, fontSize: 13),
            decoration: InputDecoration(
              hintText: canEdit ? 'Enter notes or details regarding your submission...' : 'No notes entered.',
              hintStyle: TextStyle(color: _textSecondary, fontSize: 13),
              filled: true,
              fillColor: _isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: _border)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: _border)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(PmsStudentTask task) {
    if (task.isCompleted) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF10B981).withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, color: Color(0xFF10B981)),
              SizedBox(width: 8),
              Text('Task Completed & Approved', style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );
    }

    if (task.isUnderReview) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF59E0B).withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.hourglass_empty, color: Color(0xFFF59E0B)),
              SizedBox(width: 8),
              Text('Submitted — Under Administration Review', style: TextStyle(color: Color(0xFFF59E0B), fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: _isSubmitting ? null : _submitTask,
        child: _isSubmitting
            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            : const Text('Mark Done & Submit for Review', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }

  Widget _buildAuditLogsCard() {
    final logs = _taskDetail?['activity_logs'];
    if (logs is! List || logs.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.history, size: 18, color: _textSecondary),
              const SizedBox(width: 6),
              Text('Activity Audit Log', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _textPrimary)),
            ],
          ),
          const SizedBox(height: 12),
          ...logs.map((log) {
            final action = log['action']?.toString() ?? '';
            final details = log['details']?.toString() ?? '';
            final createdAt = log['created_at']?.toString() ?? '';

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.only(top: 6, right: 8),
                    decoration: BoxDecoration(color: _primary, shape: BoxShape.circle),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(action.toUpperCase(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: _primary)),
                        Text(details, style: TextStyle(fontSize: 12, color: _textPrimary)),
                        Text(createdAt, style: TextStyle(fontSize: 10, color: _textSecondary)),
                      ],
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
}
