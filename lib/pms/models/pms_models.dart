/// Represents an authenticated PMS user (Admin, Processing Officer, Student, etc.)
class PmsUser {
  final int id;
  final String name;
  final String username;
  final String role; // 'admin', 'officer', 'student'
  final String department; // 'frontend', 'backend'
  final int? studentId;
  final String? token;
  final String? sessionId;

  PmsUser({
    required this.id,
    required this.name,
    required this.username,
    required this.role,
    this.department = 'backend',
    this.studentId,
    this.token,
    this.sessionId,
  });

  bool get isAdmin => role.toLowerCase() == 'admin';
  bool get isOfficer => role.toLowerCase() == 'officer';
  bool get isStudent => role.toLowerCase() == 'student';
  bool get isFrontendOfficer => isOfficer && department.toLowerCase() == 'frontend';
  bool get isBackendOfficer => isOfficer && department.toLowerCase() == 'backend';

  String get roleDisplay {
    if (isAdmin) return 'Administrator';
    if (isOfficer) {
      final dept = department.trim().toLowerCase();
      if (dept == 'frontend') return 'Front-End Processing Officer';
      if (dept == 'backend') return 'Back-End Processing Officer';
      return 'Processing Officer';
    }
    return 'Student';
  }

  factory PmsUser.fromJson(Map<String, dynamic> json) {
    return PmsUser(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? 'User',
      username: json['username']?.toString() ?? '',
      role: json['role']?.toString() ?? 'officer',
      department: json['department']?.toString() ?? 'backend',
      studentId: (json['student_id'] as num?)?.toInt(),
      token: json['token']?.toString(),
      sessionId: json['session_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'role': role,
      'department': department,
      'student_id': studentId,
      'token': token,
      'session_id': sessionId,
    };
  }
}

/// Statistics for PMS Dashboard
class PmsDashboardStats {
  final int totalStudents;
  final int addedThisMonth;
  final int inOnboarding;
  final int offersReceived;
  final int visaGranted;
  final int visaRefused;
  final int followupsDue;
  final int pendingCorrections;

  PmsDashboardStats({
    this.totalStudents = 0,
    this.addedThisMonth = 0,
    this.inOnboarding = 0,
    this.offersReceived = 0,
    this.visaGranted = 0,
    this.visaRefused = 0,
    this.followupsDue = 0,
    this.pendingCorrections = 0,
  });

  factory PmsDashboardStats.fromJson(Map<String, dynamic> json) {
    return PmsDashboardStats(
      totalStudents: (json['total_students'] as num?)?.toInt() ?? 0,
      addedThisMonth: (json['added_this_month'] as num?)?.toInt() ?? 0,
      inOnboarding: (json['in_onboarding'] as num?)?.toInt() ?? 0,
      offersReceived: (json['offers_received'] as num?)?.toInt() ?? 0,
      visaGranted: (json['visa_granted'] as num?)?.toInt() ?? 0,
      visaRefused: (json['visa_refused'] as num?)?.toInt() ?? 0,
      followupsDue: (json['followups_due'] as num?)?.toInt() ?? 0,
      pendingCorrections: (json['pending_corrections'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Pipeline stage item
class PmsPipelineStage {
  final int stageIndex;
  final String title;
  final int count;
  final double percentage;

  PmsPipelineStage({
    required this.stageIndex,
    required this.title,
    required this.count,
    required this.percentage,
  });

  factory PmsPipelineStage.fromJson(Map<String, dynamic> json) {
    return PmsPipelineStage(
      stageIndex: (json['stage_index'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      count: (json['count'] as num?)?.toInt() ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// Officer summary in dashboard
class PmsOfficerSummary {
  final int id;
  final String name;
  final String username;
  final String department;
  final bool active;
  final int studentCount;
  final double workloadPct;
  final int offersCount;
  final int visaGranted;
  final int dueFollowups;

  PmsOfficerSummary({
    required this.id,
    required this.name,
    required this.username,
    required this.department,
    required this.active,
    this.studentCount = 0,
    this.workloadPct = 0.0,
    this.offersCount = 0,
    this.visaGranted = 0,
    this.dueFollowups = 0,
  });

  factory PmsOfficerSummary.fromJson(Map<String, dynamic> json) {
    return PmsOfficerSummary(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      department: json['department']?.toString() ?? 'backend',
      active: json['active'] == true || json['active'] == 1,
      studentCount: (json['student_count'] as num?)?.toInt() ?? 0,
      workloadPct: (json['workload_pct'] as num?)?.toDouble() ?? 0.0,
      offersCount: (json['offers_count'] as num?)?.toInt() ?? 0,
      visaGranted: (json['visa_granted'] as num?)?.toInt() ?? 0,
      dueFollowups: (json['due_followups'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Follow-up alert item
class PmsFollowupItem {
  final int studentId;
  final String studentName;
  final String date;
  final String action;

  PmsFollowupItem({
    required this.studentId,
    required this.studentName,
    required this.date,
    required this.action,
  });

  factory PmsFollowupItem.fromJson(Map<String, dynamic> json) {
    return PmsFollowupItem(
      studentId: (json['student_id'] as num?)?.toInt() ?? 0,
      studentName: json['student_name']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      action: json['action']?.toString() ?? '',
    );
  }
}

/// Student model representing a central student record
class PmsStudent {
  final int id;
  final int sheetSr;
  final String name;
  final String counselor;
  final String branch;
  final String intake;
  final String refund;
  final String email;
  final String portalId; // UniverseItaly Portal ID / ID Card Number
  final int? officerId; // Backend officer
  final String officerName;
  final int? frontendOfficerId; // Frontend officer
  final String frontendOfficerName;
  final String offer;
  final String enrollment;
  final String visa;
  final int doneCount;
  final String nextStage;
  final String remarks;
  final String shortlisting;
  final String consent;
  final String docsChecklist;
  final String driveLink;
  final String meetingLink;
  final String? createdAt;
  final String? updatedAt;

  PmsStudent({
    required this.id,
    this.sheetSr = 0,
    required this.name,
    this.counselor = '',
    this.branch = '',
    this.intake = '',
    this.refund = '',
    this.email = '',
    this.portalId = '',
    this.officerId,
    this.officerName = 'Unassigned',
    this.frontendOfficerId,
    this.frontendOfficerName = 'Unassigned',
    this.offer = 'No',
    this.enrollment = 'No',
    this.visa = 'Pending',
    this.doneCount = 0,
    this.nextStage = 'Getting started',
    this.remarks = '',
    this.shortlisting = '',
    this.consent = '',
    this.docsChecklist = '',
    this.driveLink = '',
    this.meetingLink = '',
    this.createdAt,
    this.updatedAt,
  });

  factory PmsStudent.fromJson(Map<String, dynamic> json) {
    return PmsStudent(
      id: (json['id'] as num?)?.toInt() ?? 0,
      sheetSr: (json['sheet_sr'] as num?)?.toInt() ?? (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? 'Unnamed Student',
      counselor: json['counselor']?.toString() ?? '',
      branch: json['branch']?.toString() ?? '',
      intake: json['intake']?.toString() ?? '',
      refund: json['refund']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      portalId: json['portal_id']?.toString() ?? '',
      officerId: (json['officer_id'] as num?)?.toInt(),
      officerName: json['officer_name']?.toString() ?? 'Unassigned',
      frontendOfficerId: (json['frontend_officer_id'] as num?)?.toInt(),
      frontendOfficerName: json['frontend_officer_name']?.toString() ?? 'Unassigned',
      offer: json['offer']?.toString() ?? 'No',
      enrollment: json['enrollment']?.toString() ?? 'No',
      visa: json['visa']?.toString() ?? 'Pending',
      doneCount: (json['done_count'] as num?)?.toInt() ?? 0,
      nextStage: json['next_stage']?.toString() ?? 'Getting started',
      remarks: json['remarks']?.toString() ?? '',
      shortlisting: json['shortlisting']?.toString() ?? '',
      consent: json['consent']?.toString() ?? '',
      docsChecklist: json['docs_checklist']?.toString() ?? '',
      driveLink: json['drive_link']?.toString() ?? '',
      meetingLink: json['meeting_link']?.toString() ?? '',
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sheet_sr': sheetSr,
      'name': name,
      'counselor': counselor,
      'branch': branch,
      'intake': intake,
      'refund': refund,
      'email': email,
      'portal_id': portalId,
      'officer_id': officerId,
      'officer_name': officerName,
      'frontend_officer_id': frontendOfficerId,
      'frontend_officer_name': frontendOfficerName,
      'offer': offer,
      'enrollment': enrollment,
      'visa': visa,
      'done_count': doneCount,
      'next_stage': nextStage,
      'remarks': remarks,
      'shortlisting': shortlisting,
      'consent': consent,
      'docs_checklist': docsChecklist,
      'drive_link': driveLink,
      'meeting_link': meetingLink,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

/// Document representation for student verification
class PmsDocument {
  final int docIndex;
  final String title;
  final String status; // 'Pending', 'Received', 'Verified', 'Uploaded'
  final String? fileName;
  final int fileSize;
  final String? filePath;
  final String? uploadedAt;

  PmsDocument({
    required this.docIndex,
    required this.title,
    required this.status,
    this.fileName,
    this.fileSize = 0,
    this.filePath,
    this.uploadedAt,
  });

  bool get hasFile => filePath != null && filePath!.isNotEmpty;
  bool get isVerified => status.toLowerCase() == 'verified';
  bool get isReceived => status.toLowerCase() == 'received' || status.toLowerCase() == 'uploaded';
  bool get isPending => !hasFile && (status.isEmpty || status.toLowerCase() == 'pending');

  String get fileSizeFormatted {
    if (fileSize <= 0) return '';
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  factory PmsDocument.fromJson(Map<String, dynamic> json) {
    return PmsDocument(
      docIndex: (json['doc_index'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? 'Document',
      status: json['status']?.toString() ?? 'Pending',
      fileName: json['file_name']?.toString(),
      fileSize: (json['file_size'] as num?)?.toInt() ?? 0,
      filePath: json['file_path']?.toString(),
      uploadedAt: json['uploaded_at']?.toString(),
    );
  }
}

/// Correction request submitted by an officer or student
class PmsCorrectionRequest {
  final int id;
  final int studentId;
  final String studentName;
  final String portalId;
  final int requestedBy;
  final String requestedByName;
  final String fieldName;
  final String? oldValue;
  final String newValue;
  final String reason;
  final String status; // 'pending', 'approved', 'rejected'
  final int? reviewedBy;
  final String? reviewedByName;
  final String? reviewedAt;
  final String? reviewerNotes;
  final String createdAt;

  PmsCorrectionRequest({
    required this.id,
    required this.studentId,
    required this.studentName,
    this.portalId = '',
    required this.requestedBy,
    required this.requestedByName,
    required this.fieldName,
    this.oldValue,
    required this.newValue,
    required this.reason,
    required this.status,
    this.reviewedBy,
    this.reviewedByName,
    this.reviewedAt,
    this.reviewerNotes,
    required this.createdAt,
  });

  bool get isPending => status.toLowerCase() == 'pending';
  bool get isApproved => status.toLowerCase() == 'approved';
  bool get isRejected => status.toLowerCase() == 'rejected';

  factory PmsCorrectionRequest.fromJson(Map<String, dynamic> json) {
    return PmsCorrectionRequest(
      id: (json['id'] as num?)?.toInt() ?? 0,
      studentId: (json['student_id'] as num?)?.toInt() ?? 0,
      studentName: json['student_name']?.toString() ?? 'Student',
      portalId: json['portal_id']?.toString() ?? '',
      requestedBy: (json['requested_by'] as num?)?.toInt() ?? 0,
      requestedByName: json['requested_by_name']?.toString() ?? 'User',
      fieldName: json['field_name']?.toString() ?? '',
      oldValue: json['old_value']?.toString(),
      newValue: json['new_value']?.toString() ?? '',
      reason: json['reason']?.toString() ?? '',
      status: json['status']?.toString() ?? 'pending',
      reviewedBy: (json['reviewed_by'] as num?)?.toInt(),
      reviewedByName: json['reviewed_by_name']?.toString(),
      reviewedAt: json['reviewed_at']?.toString(),
      reviewerNotes: json['reviewer_notes']?.toString(),
      createdAt: json['created_at']?.toString() ?? '',
    );
  }
}
