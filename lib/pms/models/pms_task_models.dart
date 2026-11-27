import 'package:flutter/foundation.dart';

/// Represents a master task catalog template.
class PmsTaskTemplate {
  final int id;
  final String title;
  final String description;
  final String priority;
  final String category;
  final int defaultDeadlineDays;
  final bool requiresBiometric;

  const PmsTaskTemplate({
    required this.id,
    required this.title,
    this.description = '',
    this.priority = 'Normal',
    this.category = 'general',
    this.defaultDeadlineDays = 7,
    this.requiresBiometric = false,
  });

  factory PmsTaskTemplate.fromJson(Map<String, dynamic> json) {
    return PmsTaskTemplate(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      priority: json['priority']?.toString() ?? 'Normal',
      category: json['category']?.toString() ?? 'general',
      defaultDeadlineDays: json['default_deadline_days'] is int
          ? json['default_deadline_days']
          : int.tryParse(json['default_deadline_days']?.toString() ?? '7') ?? 7,
      requiresBiometric: json['requires_biometric'] == 1 || json['requires_biometric'] == true || json['requires_biometric'] == '1',
    );
  }
}

/// Represents an individual task assignment for a student.
class PmsStudentTask {
  final int id;
  final int taskId;
  final int studentId;
  final String title;
  final String description;
  final String priority;
  final String status;
  final String biometricStatus;
  final DateTime? deadline;
  final DateTime? completedAt;
  final String assignedByName;
  final String assignedDate;
  final String studentNotes;
  final String adminFeedback;
  final bool requiresBiometric;
  final String category;
  final String instructions;
  final String attachmentPath;

  const PmsStudentTask({
    required this.id,
    required this.taskId,
    required this.studentId,
    required this.title,
    this.description = '',
    this.priority = 'Normal',
    this.status = 'Assigned',
    this.biometricStatus = 'Not Required',
    this.deadline,
    this.completedAt,
    this.assignedByName = 'Admin',
    this.assignedDate = '',
    this.studentNotes = '',
    this.adminFeedback = '',
    this.requiresBiometric = false,
    this.category = 'general',
    this.instructions = '',
    this.attachmentPath = '',
  });

  bool get isCompleted => status == 'Completed';
  bool get isUnderReview => status == 'Submitted' || status == 'Under Review';
  bool get isCorrectionRequired => status == 'Correction Required';
  bool get isPending => status == 'Assigned' || status == 'Pending';
  bool get isInProgress => status == 'In Progress';
  bool get isBiometricVerified => biometricStatus == 'Verified';
  bool get isOverdue => deadline != null && deadline!.isBefore(DateTime.now()) && !isCompleted && status != 'Cancelled';

  factory PmsStudentTask.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic val) {
      if (val == null || val.toString().trim().isEmpty) return null;
      try {
        return DateTime.parse(val.toString());
      } catch (_) {
        return null;
      }
    }

    return PmsStudentTask(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      taskId: json['task_id'] is int ? json['task_id'] : int.tryParse(json['task_id']?.toString() ?? '0') ?? 0,
      studentId: json['student_id'] is int ? json['student_id'] : int.tryParse(json['student_id']?.toString() ?? '0') ?? 0,
      title: json['title']?.toString() ?? json['task_title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      priority: json['priority']?.toString() ?? 'Normal',
      status: json['status']?.toString() ?? 'Assigned',
      biometricStatus: json['biometric_status']?.toString() ?? 'Not Required',
      deadline: parseDate(json['deadline']),
      completedAt: parseDate(json['completed_at']),
      assignedByName: json['assigned_by_name']?.toString() ?? 'Admin',
      assignedDate: json['assigned_date']?.toString() ?? '',
      studentNotes: json['student_notes']?.toString() ?? '',
      adminFeedback: json['admin_feedback']?.toString() ?? '',
      requiresBiometric: json['requires_biometric'] == 1 || json['requires_biometric'] == true || json['requires_biometric'] == '1',
      category: json['category']?.toString() ?? 'general',
      instructions: json['instructions']?.toString() ?? '',
      attachmentPath: json['attachment_path']?.toString() ?? json['task_attachment']?.toString() ?? '',
    );
  }
}

/// Overall student task processing progress dashboard model.
class PmsStudentProgress {
  final int studentId;
  final String studentName;
  final String studentEmail;
  final int totalTasks;
  final int completedTasks;
  final int pendingTasks;
  final int inProgressTasks;
  final int underReviewTasks;
  final int correctionTasks;
  final int rejectedTasks;
  final int biometricVerified;
  final int overdueTasks;
  final int completionPct;
  final bool isFullyCompleted;

  const PmsStudentProgress({
    this.studentId = 0,
    this.studentName = '',
    this.studentEmail = '',
    this.totalTasks = 0,
    this.completedTasks = 0,
    this.pendingTasks = 0,
    this.inProgressTasks = 0,
    this.underReviewTasks = 0,
    this.correctionTasks = 0,
    this.rejectedTasks = 0,
    this.biometricVerified = 0,
    this.overdueTasks = 0,
    this.completionPct = 0,
    this.isFullyCompleted = false,
  });

  factory PmsStudentProgress.fromJson(Map<String, dynamic> json) {
    int toInt(dynamic val) => val is int ? val : int.tryParse(val?.toString() ?? '0') ?? 0;

    return PmsStudentProgress(
      studentId: toInt(json['student_id']),
      studentName: json['student_name']?.toString() ?? '',
      studentEmail: json['student_email']?.toString() ?? '',
      totalTasks: toInt(json['total_tasks']),
      completedTasks: toInt(json['completed_tasks']),
      pendingTasks: toInt(json['pending_tasks']),
      inProgressTasks: toInt(json['in_progress_tasks']),
      underReviewTasks: toInt(json['under_review_tasks']),
      correctionTasks: toInt(json['correction_tasks']),
      rejectedTasks: toInt(json['rejected_tasks']),
      biometricVerified: toInt(json['biometric_verified']),
      overdueTasks: toInt(json['overdue_tasks']),
      completionPct: toInt(json['completion_pct']),
      isFullyCompleted: json['is_fully_completed'] == true || json['is_fully_completed'] == 1,
    );
  }
}

/// In-app notification model.
class PmsNotificationItem {
  final int id;
  final String title;
  final String body;
  final String type;
  final int? targetId;
  final bool isRead;
  final DateTime? createdAt;

  const PmsNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    this.type = 'general',
    this.targetId,
    this.isRead = false,
    this.createdAt,
  });

  factory PmsNotificationItem.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic val) {
      if (val == null) return null;
      try { return DateTime.parse(val.toString()); } catch (_) { return null; }
    }

    return PmsNotificationItem(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      body: json['body']?.toString() ?? '',
      type: json['type']?.toString() ?? 'general',
      targetId: json['target_id'] != null ? int.tryParse(json['target_id'].toString()) : null,
      isRead: json['is_read'] == 1 || json['is_read'] == true || json['is_read'] == '1',
      createdAt: parseDate(json['created_at']),
    );
  }
}

/// Result of a biometric authentication attempt.
class BiometricAuthOutcome {
  final bool isSuccess;
  final String method;
  final String message;
  final String? errorCode;

  const BiometricAuthOutcome({
    required this.isSuccess,
    this.method = 'android_native_biometric',
    this.message = '',
    this.errorCode,
  });
}
