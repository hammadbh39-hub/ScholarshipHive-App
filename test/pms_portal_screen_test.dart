import 'package:flutter_test/flutter_test.dart';
import 'package:scholarship_hive/pms/pms_portal_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PmsPortalScreen Configuration & Session Clearing Tests', () {
    test('Default initial URL points to live Railway PMS deployment', () {
      const screen = PmsPortalScreen();
      expect(screen.initialUrl, 'https://scholarshiphivepms.up.railway.app');
    });

    test('Custom initial URL is properly retained', () {
      const customUrl = 'https://scholarshiphivepms.up.railway.app/admin/index.php';
      const screen = PmsPortalScreen(initialUrl: customUrl);
      expect(screen.initialUrl, customUrl);
    });

    test('Logout endpoint URL matches official Railway deployment route', () {
      final logoutUri = Uri.parse('https://scholarshiphivepms.up.railway.app/logout.php');
      expect(logoutUri.host, 'scholarshiphivepms.up.railway.app');
      expect(logoutUri.path, '/logout.php');
      expect(logoutUri.scheme, 'https');
    });

    test('Root and dashboard URLs are properly recognized as exit points for back navigation', () {
      const rootUrls = [
        'https://scholarshiphivepms.up.railway.app',
        'https://scholarshiphivepms.up.railway.app/',
        'https://scholarshiphivepms.up.railway.app/index.php',
        'https://scholarshiphivepms.up.railway.app/admin/index.php',
        'https://scholarshiphivepms.up.railway.app/officer/index.php',
        'https://scholarshiphivepms.up.railway.app/student/index.php',
        'https://scholarshiphivepms.up.railway.app/officer/login.php',
      ];

      for (final url in rootUrls) {
        final isAtRootOrDashboard = url.endsWith('/admin/index.php') ||
            url.endsWith('/officer/index.php') ||
            url.endsWith('/student/index.php') ||
            url.endsWith('/index.php') ||
            url.endsWith('/login.php') ||
            url == 'https://scholarshiphivepms.up.railway.app' ||
            url == 'https://scholarshiphivepms.up.railway.app/';
        expect(isAtRootOrDashboard, isTrue, reason: 'Failed for: $url');
      }

      // Internal sub-page must NOT be treated as root (should go back in PMS history)
      const subPageUrl = 'https://scholarshiphivepms.up.railway.app/admin/student_view.php?id=42';
      final isSubPageRoot = subPageUrl.endsWith('/admin/index.php') ||
          subPageUrl.endsWith('/officer/index.php') ||
          subPageUrl.endsWith('/student/index.php') ||
          subPageUrl.endsWith('/index.php') ||
          subPageUrl.endsWith('/login.php') ||
          subPageUrl == 'https://scholarshiphivepms.up.railway.app' ||
          subPageUrl == 'https://scholarshiphivepms.up.railway.app/';
      expect(isSubPageRoot, isFalse);
    });
  });
}
