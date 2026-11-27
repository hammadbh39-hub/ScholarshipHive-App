import 'package:flutter_test/flutter_test.dart';
import 'package:scholarship_hive/pms/models/pms_models.dart';
import 'package:scholarship_hive/pms/services/pms_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PMS Data Models Test Suite', () {
    test('PmsUser role identification and permissions', () {
      final admin = PmsUser(
        id: 1,
        name: 'Super Admin',
        username: 'admin',
        role: 'admin',
      );
      expect(admin.isAdmin, isTrue);
      expect(admin.isOfficer, isFalse);
      expect(admin.roleDisplay, 'Administrator');

      final feOfficer = PmsUser(
        id: 510,
        name: 'Nimra',
        username: 'nimra',
        role: 'officer',
        department: 'frontend',
      );
      expect(feOfficer.isOfficer, isTrue);
      expect(feOfficer.isFrontendOfficer, isTrue);
      expect(feOfficer.isBackendOfficer, isFalse);
      expect(feOfficer.roleDisplay, 'Front-End Processing Officer');

      final beOfficer = PmsUser(
        id: 2,
        name: 'Minahil',
        username: 'minahil',
        role: 'officer',
        department: 'backend',
      );
      expect(beOfficer.isOfficer, isTrue);
      expect(beOfficer.isBackendOfficer, isTrue);
      expect(beOfficer.isFrontendOfficer, isFalse);
      expect(beOfficer.roleDisplay, 'Back-End Processing Officer');

      final student = PmsUser(
        id: 260,
        name: 'Sajjad Khan',
        username: 'sajjad.khan',
        role: 'student',
        studentId: 1,
      );
      expect(student.isStudent, isTrue);
      expect(student.studentId, 1);
    });

    test('PmsStudent serialization and stage count', () {
      final json = {
        'id': 1,
        'sheet_sr': 1,
        'name': 'Sajjad Khan',
        'counselor': 'Ali Haider',
        'branch': 'Lahore',
        'intake': '2026/2027',
        'refund': '30%',
        'email': 'sajjad@example.com',
        'portal_id': 'UNI-IT-9812',
        'officer_id': 2,
        'officer_name': 'Minahil',
        'frontend_officer_id': 510,
        'frontend_officer_name': 'Nimra',
        'offer': 'Yes',
        'enrollment': 'No',
        'visa': 'Pending',
        'done_count': 6,
        'next_stage': 'Enrollment / summary',
      };

      final student = PmsStudent.fromJson(json);
      expect(student.id, 1);
      expect(student.name, 'Sajjad Khan');
      expect(student.portalId, 'UNI-IT-9812');
      expect(student.offer, 'Yes');
      expect(student.doneCount, 6);
      expect(student.officerName, 'Minahil');
      expect(student.frontendOfficerName, 'Nimra');

      final backToJson = student.toJson();
      expect(backToJson['name'], 'Sajjad Khan');
      expect(backToJson['portal_id'], 'UNI-IT-9812');
    });

    test('PmsCorrectionRequest status checks', () {
      final req = PmsCorrectionRequest(
        id: 101,
        studentId: 1,
        studentName: 'Sajjad Khan',
        requestedBy: 510,
        requestedByName: 'Nimra',
        fieldName: 'name',
        oldValue: 'Sajjad Khan',
        newValue: 'Muhammad Sajjad Khan',
        reason: 'Name spelling correction as per Passport',
        status: 'pending',
        createdAt: '2026-11-11 00:00:00',
      );

      expect(req.isPending, isTrue);
      expect(req.isApproved, isFalse);
      expect(req.isRejected, isFalse);
    });

    test('PmsDocument file size formatting and verification status', () {
      final docWithFile = PmsDocument(
        docIndex: 0,
        title: 'Passport',
        status: 'Received',
        fileName: 'Passport.pdf',
        fileSize: 2500000,
        filePath: 'uploads/documents/1/Passport.pdf',
      );

      expect(docWithFile.hasFile, isTrue);
      expect(docWithFile.isReceived, isTrue);
      expect(docWithFile.fileSizeFormatted, '2.4 MB');

      final pendingDoc = PmsDocument(
        docIndex: 7,
        title: 'Bank Statement',
        status: 'Pending',
      );

      expect(pendingDoc.hasFile, isFalse);
      expect(pendingDoc.isPending, isTrue);
    });

    test('PmsService singleton instance check', () {
      final s1 = PmsService.instance;
      final s2 = PmsService();
      expect(identical(s1, s2), isTrue);
      expect(s1.baseUrl, 'https://scholarshiphivepms.up.railway.app');
    });
  });
}
