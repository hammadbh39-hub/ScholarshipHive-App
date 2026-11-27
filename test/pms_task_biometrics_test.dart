import 'package:flutter_test/flutter_test.dart';
import 'package:scholarship_hive/pms/models/pms_task_models.dart';

void main() {
  group('PMS Task & Biometric Models Unit Tests', () {
    test('PmsTaskTemplate serialization and properties', () {
      final json = {
        'id': 1,
        'title': 'Submit Passport Copy',
        'description': 'Scanned first page',
        'priority': 'High',
        'category': 'document',
        'default_deadline_days': 5,
        'requires_biometric': 0,
        'is_active': 1,
      };

      final template = PmsTaskTemplate.fromJson(json);
      expect(template.id, 1);
      expect(template.title, 'Submit Passport Copy');
      expect(template.priority, 'High');
      expect(template.requiresBiometric, isFalse);
    });

    test('PmsStudentTask parsing with biometric requirement', () {
      final json = {
        'id': 42,
        'task_id': 3,
        'student_id': 1,
        'title': 'Biometric Verification',
        'description': 'Fingerprint authentication required',
        'category': 'biometric',
        'priority': 'High',
        'requires_biometric': 1,
        'status': 'Assigned',
        'biometric_status': 'Pending',
        'deadline': '2026-12-01 12:00:00',
        'assigned_by': 1,
        'assigned_by_name': 'Admin',
        'assigned_date': '2026-11-18 10:00:00',
        'student_notes': '',
        'admin_feedback': '',
      };

      final task = PmsStudentTask.fromJson(json);
      expect(task.id, 42);
      expect(task.title, 'Biometric Verification');
      expect(task.requiresBiometric, isTrue);
      expect(task.isCompleted, isFalse);
      expect(task.isPending, isTrue);
    });

    test('PmsStudentProgress milestone calculation', () {
      const progress = PmsStudentProgress(
        studentId: 1,
        studentName: 'Test Student',
        totalTasks: 4,
        completedTasks: 3,
        pendingTasks: 1,
        completionPct: 75,
        isFullyCompleted: false,
      );

      expect(progress.totalTasks, 4);
      expect(progress.completedTasks, 3);
      expect(progress.completionPct, 75);
      expect(progress.isFullyCompleted, isFalse);
    });

    test('PmsNotificationItem deserialization', () {
      final json = {
        'id': 101,
        'title': 'New Task Assigned',
        'body': 'Please upload your passport by tomorrow.',
        'type': 'task_assigned',
        'target_id': 42,
        'is_read': 0,
        'created_at': '2026-11-18 11:00:00',
      };

      final notif = PmsNotificationItem.fromJson(json);
      expect(notif.id, 101);
      expect(notif.title, 'New Task Assigned');
      expect(notif.isRead, isFalse);
      expect(notif.type, 'task_assigned');
    });

    test('BiometricAuthOutcome success & failure representations', () {
      const successOutcome = BiometricAuthOutcome(
        isSuccess: true,
        method: 'android_native_biometric',
        message: 'Authenticated successfully',
      );
      expect(successOutcome.isSuccess, isTrue);
      expect(successOutcome.method, 'android_native_biometric');
      expect(successOutcome.errorCode, isNull);

      const failedOutcome = BiometricAuthOutcome(
        isSuccess: false,
        method: 'android_native_biometric',
        message: 'User cancelled biometric prompt',
        errorCode: 'USER_CANCEL',
      );
      expect(failedOutcome.isSuccess, isFalse);
      expect(failedOutcome.message, 'User cancelled biometric prompt');
      expect(failedOutcome.errorCode, 'USER_CANCEL');
    });
  });
}
