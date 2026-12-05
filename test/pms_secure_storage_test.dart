import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_secure_storage/test/test_flutter_secure_storage_platform.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:scholarship_hive/pms/services/pms_service.dart';

class _FailingWriteSecureStoragePlatform extends TestFlutterSecureStoragePlatform {
  _FailingWriteSecureStoragePlatform() : super({});

  @override
  Future<void> write({
    required String key,
    required String value,
    required Map<String, String> options,
  }) async {
    throw Exception('Simulated secure storage write failure');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PmsService Secure Storage & Session Migration Tests', () {
    test('Migrates legacy SharedPreferences tokens/cookies into FlutterSecureStorage and preserves session', () async {
      FlutterSecureStorage.setMockInitialValues({});
      SharedPreferences.setMockInitialValues({
        'pms_auth_token_v1': 'legacy-bearer-token-123',
        'pms_session_cookie_v1': 'PHPSESSID=legacycookie456',
        'pms_user_cache_v1': jsonEncode({
          'id': 42,
          'name': 'Existing Officer',
          'username': 'officer.one',
          'role': 'officer',
          'department': 'backend',
          'token': 'legacy-bearer-token-123',
          'session_id': 'PHPSESSID=legacycookie456',
        }),
      });

      final service = PmsService.instance;
      await service.restoreSession(triggerSync: false);

      expect(service.isAuthenticated, isTrue);
      expect(service.currentUser?.username, 'officer.one');
      expect(service.authToken, 'legacy-bearer-token-123');
      expect(service.sessionCookie, 'PHPSESSID=legacycookie456');

      const secure = FlutterSecureStorage();
      expect(await secure.read(key: 'pms_auth_token_v1'), 'legacy-bearer-token-123');
      expect(await secure.read(key: 'pms_session_cookie_v1'), 'PHPSESSID=legacycookie456');

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('pms_auth_token_v1'), isNull);
      expect(prefs.getString('pms_session_cookie_v1'), isNull);
      final cachedUser = jsonDecode(prefs.getString('pms_user_cache_v1')!) as Map<String, dynamic>;
      expect(cachedUser.containsKey('token'), isFalse);
      expect(cachedUser.containsKey('session_id'), isFalse);
      expect(cachedUser['username'], 'officer.one');

      await service.logout(skipRemote: true);
    });

    test('Restores session from FlutterSecureStorage and logout wipes both storages', () async {
      FlutterSecureStorage.setMockInitialValues({
        'pms_auth_token_v1': 'secure-token-789',
        'pms_session_cookie_v1': 'PTPSESSID=securecookie000',
      });
      SharedPreferences.setMockInitialValues({
        'pms_user_cache_v1': jsonEncode({
          'id': 7,
          'name': 'Student User',
          'username': 'student.seven',
          'role': 'student',
          'student_id': 7,
        }),
      });

      final service = PmsService.instance;
      await service.restoreSession(triggerSync: false);

      expect(service.isAuthenticated, isTrue);
      expect(service.authToken, 'secure-token-789');
      expect(service.sessionCookie, 'PTPSESSID=securecookie000');

      await service.logout(skipRemote: true);

      expect(service.isAuthenticated, isFalse);
      expect(service.authToken, isNull);
      expect(service.sessionCookie, isNull);

      const secure = FlutterSecureStorage();
      expect(await secure.read(key: 'pms_auth_token_v1'), isNull);
      expect(await secure.read(key: 'pms_session_cookie_v1'), isNull);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('pms_user_cache_v1'), isNull);
    });

    test('Fallback user builder avoids synthetic staff IDs and hardcoded departments', () {
      final service = PmsService.instance;
      final officerA = service.buildFallbackUser(username: 'nimra', role: 'officer');
      final officerB = service.buildFallbackUser(username: 'minahil', role: 'officer');
      final admin = service.buildFallbackUser(username: 'admin', role: 'admin');

      expect(officerA.id, 0);
      expect(officerB.id, 0);
      expect(admin.id, 0);
      expect(officerA.department, isEmpty);
      expect(officerB.department, isEmpty);
      expect(officerA.role, 'officer');
      expect(officerA.roleDisplay, 'Processing Officer');
      expect(admin.role, 'admin');
    });

    test('Does not delete legacy SharedPreferences values if secure storage write fails', () async {
      FlutterSecureStoragePlatform.instance = _FailingWriteSecureStoragePlatform();
      SharedPreferences.setMockInitialValues({
        'pms_auth_token_v1': 'legacy-token-keep',
        'pms_session_cookie_v1': 'PHPSESSID=legacycookiekeep',
        'pms_user_cache_v1': jsonEncode({
          'id': 12,
          'name': 'Fallback Officer',
          'username': 'officer.two',
          'role': 'officer',
          'token': 'legacy-token-keep',
          'session_id': 'PHPSESSID=legacycookiekeep',
        }),
      });

      final service = PmsService.instance;
      await service.restoreSession(triggerSync: false);

      expect(service.isAuthenticated, isTrue);
      expect(service.authToken, 'legacy-token-keep');
      expect(service.sessionCookie, 'PHPSESSID=legacycookiekeep');

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('pms_auth_token_v1'), 'legacy-token-keep');
      expect(prefs.getString('pms_session_cookie_v1'), 'PHPSESSID=legacycookiekeep');
      final cachedUser = jsonDecode(prefs.getString('pms_user_cache_v1')!) as Map<String, dynamic>;
      expect(cachedUser['token'], 'legacy-token-keep');
      expect(cachedUser['session_id'], 'PHPSESSID=legacycookiekeep');

      FlutterSecureStorage.setMockInitialValues({});
      await service.logout(skipRemote: true);
    });
  });
}
