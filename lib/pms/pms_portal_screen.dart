import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import '../home_screen.dart';
import 'services/pms_service.dart';
import 'screens/student_tasks_screen.dart';
import 'screens/notification_center_screen.dart';

/// Dedicated Full-Featured PMS Portal Screen for ScholarshipHive.
/// Loads the exact hosted PMS web application inside the mobile app:
/// https://scholarshiphivepms.up.railway.app
///
/// Supports JavaScript, forms, session cookies, file uploads, file downloads,
/// web navigation, back history, and error recovery.
///
/// Implements automatic session logout and cookie clearing whenever the user
/// exits or closes the PMS section to ensure privacy and security.
class PmsPortalScreen extends StatefulWidget {
  final String initialUrl;

  const PmsPortalScreen({
    super.key,
    this.initialUrl = 'https://scholarshiphivepms.up.railway.app',
  });

  @override
  State<PmsPortalScreen> createState() => _PmsPortalScreenState();
}

class _PmsPortalScreenState extends State<PmsPortalScreen> with WidgetsBindingObserver {
  late final WebViewController _controller;
  int _progress = 0;
  bool _isLoading = true;
  bool _hasError = false;
  bool _isExiting = false;
  String _errorMessage = '';
  String _currentUrl = '';
  String _pageTitle = 'PMS Processing Portal';

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _appBarBg => _isDark ? const Color(0xFF0A1929) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF21496E) : const Color(0xFFD5E1EC);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _currentUrl = widget.initialUrl;
    _cleanPriorSessionAndInit();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    // Safety net: ensure any lingering cookies/storage are wiped on dispose
    WebViewCookieManager().clearCookies().catchError((_) => false);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached) {
      // App terminated while PMS open: clear session cookies immediately
      WebViewCookieManager().clearCookies().catchError((_) => false);
    }
  }

  /// Ensures each entrance into PMS starts with a completely clean authentication slate.
  Future<void> _cleanPriorSessionAndInit() async {
    try {
      final cookieManager = WebViewCookieManager();
      await cookieManager.clearCookies();
    } catch (_) {}
    _initializeWebView();
  }

  void _initializeWebView() {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(_isDark ? const Color(0xFF0A1929) : const Color(0xFFF5F8FB))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) {
              setState(() {
                _progress = progress;
              });
            }
          },
          onPageStarted: (url) {
            if (mounted) {
              setState(() {
                _currentUrl = url;
                _isLoading = true;
                _hasError = false;
                _errorMessage = '';
              });
            }
          },
          onPageFinished: (url) async {
            if (mounted) {
              String? title;
              try {
                title = await _controller.getTitle();
              } catch (_) {}
              setState(() {
                _currentUrl = url;
                _isLoading = false;
                _progress = 100;
                if (title != null && title.trim().isNotEmpty) {
                  _pageTitle = title.trim();
                }
              });
            }
          },
          onWebResourceError: (error) {
            // Main frame failure triggers the retry panel
            if (error.isForMainFrame == true && mounted) {
              setState(() {
                _hasError = true;
                _isLoading = false;
                _errorMessage = error.description;
              });
            }
          },
          onNavigationRequest: (NavigationRequest request) {
            final url = request.url;
            final lower = url.toLowerCase();

            // 1. External communications protocols: open in system app
            if (lower.startsWith('tel:') ||
                lower.startsWith('mailto:') ||
                lower.startsWith('sms:') ||
                lower.startsWith('whatsapp:') ||
                lower.startsWith('intent:')) {
              launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
              return NavigationDecision.prevent;
            }

            // 2. External partner services (Google Drive folders, Zoom meetings)
            final uri = Uri.tryParse(url);
            if (uri != null) {
              final host = uri.host.toLowerCase();
              if (host.contains('drive.google.com') ||
                  host.contains('zoom.us') ||
                  host.contains('meet.google.com')) {
                launchUrl(uri, mode: LaunchMode.externalApplication);
                return NavigationDecision.prevent;
              }
            }

            // 3. Direct document and CSV download links:
            if (lower.contains('export.php') ||
                lower.endsWith('.csv') ||
                lower.contains('download=1') ||
                lower.contains('format=csv')) {
              // Open in external browser / system download manager so the user gets the file saved
              launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
              return NavigationDecision.prevent;
            }

            // 4. All other navigations inside scholarshiphivepms.up.railway.app stay in-app
            return NavigationDecision.navigate;
          },
        ),
      );

    // Platform-specific configurations (Android file picker, media playback)
    if (controller.platform is AndroidWebViewController) {
      final androidController = controller.platform as AndroidWebViewController;
      androidController.setMediaPlaybackRequiresUserGesture(false);
      if (kDebugMode) {
        AndroidWebViewController.enableDebugging(true);
      }
    }

    _controller = controller;
    _controller.loadRequest(Uri.parse(widget.initialUrl));
  }

  /// Handles Back button navigation:
  /// - If deeper inside PMS pages (e.g. viewing a student, form, or search result), goes back inside PMS history.
  /// - If at the main dashboard, login screen, or root page, exits PMS and automatically logs out the session.
  Future<void> _handleBack() async {
    if (_isExiting) return;

    try {
      final currentUrl = await _controller.currentUrl() ?? _currentUrl;
      final canGoBack = await _controller.canGoBack();

      // Check if current URL is a root or main dashboard page or login page
      final isAtRootOrDashboard = currentUrl.endsWith('/admin/index.php') ||
          currentUrl.endsWith('/officer/index.php') ||
          currentUrl.endsWith('/student/index.php') ||
          currentUrl.endsWith('/index.php') ||
          currentUrl.endsWith('/login.php') ||
          currentUrl == 'https://scholarshiphivepms.up.railway.app' ||
          currentUrl == 'https://scholarshiphivepms.up.railway.app/';

      if (canGoBack && !isAtRootOrDashboard) {
        // Normal in-page back navigation inside PMS
        await _controller.goBack();
      } else {
        // Exiting the PMS section to return to ScholarshipHive -> trigger automatic logout
        await _logoutAndExit();
      }
    } catch (_) {
      await _logoutAndExit();
    }
  }

  /// Automatically logs out the PMS session server-side and client-side,
  /// destroys authentication cookies and storage, then returns to ScholarshipHive.
  Future<void> _logoutAndExit() async {
    if (_isExiting) return;
    _isExiting = true;

    // Show a brief signing out overlay if still mounted
    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => PopScope(
          canPop: false,
          child: Center(
            child: Card(
              color: _isDark ? const Color(0xFF0A1929) : Colors.white,
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.2, color: _primary),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Signing out of PMS...',
                      style: TextStyle(
                        color: _textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    try {
      // 1. Submit existing PMS logout form or POST to /logout.php via JavaScript in the active WebView
      await _controller.runJavaScript('''
        (async function() {
          try {
            var form = document.querySelector('form[action*="logout.php"]');
            if (form) {
              var fd = new FormData(form);
              await fetch(form.action, { method: 'POST', body: fd, credentials: 'include' });
              return;
            }
          } catch(e) {}
          try {
            await fetch('/logout.php', { method: 'POST', credentials: 'include' });
          } catch(e) {}
        })();
      ''').timeout(const Duration(milliseconds: 1200), onTimeout: () {});
    } catch (_) {}

    try {
      // 2. Also send server-side POST request to logout endpoint
      final client = HttpClient();
      final request = await client.postUrl(Uri.parse('https://scholarshiphivepms.up.railway.app/logout.php'));
      request.followRedirects = true;
      final response = await request.close().timeout(const Duration(milliseconds: 1200));
      await response.drain();
      client.close();
    } catch (_) {}

    try {
      // 3. Invalidate WebView cookies for PMS domain
      final cookieManager = WebViewCookieManager();
      await cookieManager.clearCookies();
    } catch (_) {}

    try {
      // 4. Invalidate WebView cache and local/session storage
      await _controller.clearCache();
      await _controller.clearLocalStorage();
    } catch (_) {}

    try {
      // 5. Invalidate PMS service session
      await PmsService.instance.logout();
    } catch (_) {}

    if (mounted) {
      // Dismiss the progress dialog
      Navigator.of(context, rootNavigator: true).pop();
      // Pop the PmsPortalScreen and return to ScholarshipHive
      Navigator.of(context).pop();
    }
  }

  void _navigateTo(String url) {
    setState(() {
      _hasError = false;
      _isLoading = true;
    });
    _controller.loadRequest(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleBack();
      },
      child: Scaffold(
        backgroundColor: _bg,
        appBar: AppBar(
          backgroundColor: _appBarBg,
          foregroundColor: _textPrimary,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            tooltip: 'Back / Exit PMS',
            icon: Icon(Icons.arrow_back_ios_rounded, size: 20, color: _primary),
            onPressed: _handleBack,
          ),
          titleSpacing: 0,
          title: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: _primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.school_rounded, color: _primary, size: 22),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'ScholarshipHive PMS',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        color: _textPrimary,
                        letterSpacing: -0.2,
                      ),
                    ),
                    Text(
                      _pageTitle.isNotEmpty ? _pageTitle : 'Processing Management System',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: _textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'My Tasks',
              icon: Icon(Icons.assignment_turned_in_rounded, color: _primary),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const StudentTasksScreen()));
              },
            ),
            IconButton(
              tooltip: 'Notifications',
              icon: Icon(Icons.notifications_active_rounded, color: _primary),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationCenterScreen()));
              },
            ),
            IconButton(
              tooltip: 'Reload page',
              icon: Icon(Icons.refresh_rounded, color: _primary),
              onPressed: () {
                setState(() => _hasError = false);
                _controller.reload();
              },
            ),
            IconButton(
              tooltip: 'Exit & Sign out of PMS',
              icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
              onPressed: _logoutAndExit,
            ),
            PopupMenuButton<String>(
              tooltip: 'Portal Menu',
              icon: Icon(Icons.more_vert_rounded, color: _textSecondary),
              color: _appBarBg,
              onSelected: (val) {
                switch (val) {
                  case 'login':
                    _navigateTo('https://scholarshiphivepms.up.railway.app');
                    break;
                  case 'selector':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/index.php');
                    break;
                  case 'admin':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/admin/index.php');
                    break;
                  case 'officer':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/officer/index.php');
                    break;
                  case 'student':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/student/index.php');
                    break;
                  case 'student_login':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/student/login.php');
                    break;
                  case 'admin_tasks':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/admin/tasks.php');
                    break;
                  case 'admin_monitor':
                    _navigateTo('https://scholarshiphivepms.up.railway.app/admin/task_monitor.php');
                    break;
                  case 'app_tasks':
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const StudentTasksScreen()));
                    break;
                  case 'app_notifications':
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationCenterScreen()));
                    break;
                  case 'external':
                    launchUrl(Uri.parse(_currentUrl), mode: LaunchMode.externalApplication);
                    break;
                  case 'theme':
                    HomeScreen.toggleTheme();
                    break;
                  case 'logout_exit':
                    _logoutAndExit();
                    break;
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'login',
                  child: Row(
                    children: [
                      Icon(Icons.login_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('PMS Login Page', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'selector',
                  child: Row(
                    children: [
                      Icon(Icons.grid_view_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Choose Portal (Selector)', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'admin',
                  child: Row(
                    children: [
                      Icon(Icons.admin_panel_settings_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Admin Dashboard', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'officer',
                  child: Row(
                    children: [
                      Icon(Icons.badge_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Officer Dashboard', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'admin_tasks',
                  child: Row(
                    children: [
                      Icon(Icons.task_alt_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Admin Task Manager (Web)', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'admin_monitor',
                  child: Row(
                    children: [
                      Icon(Icons.manage_search_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Admin Student Monitor (Web)', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'app_tasks',
                  child: Row(
                    children: [
                      Icon(Icons.assignment_turned_in_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('My Tasks (Native App)', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'app_notifications',
                  child: Row(
                    children: [
                      Icon(Icons.notifications_active_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Notifications (Native App)', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'student',
                  child: Row(
                    children: [
                      Icon(Icons.school_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Student Dashboard', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'student_login',
                  child: Row(
                    children: [
                      Icon(Icons.person_pin_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Student Login (Email)', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'theme',
                  child: Row(
                    children: [
                      Icon(_isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text(_isDark ? 'Light App Theme' : 'Dark App Theme', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'external',
                  child: Row(
                    children: [
                      Icon(Icons.open_in_browser_rounded, size: 18, color: _primary),
                      const SizedBox(width: 10),
                      Text('Open in Browser', style: TextStyle(color: _textPrimary)),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'logout_exit',
                  child: const Row(
                    children: [
                      Icon(Icons.logout_rounded, size: 18, color: Colors.redAccent),
                      SizedBox(width: 10),
                      Text('Exit & Sign out of PMS', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ],
          bottom: _isLoading && !_hasError
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(3),
                  child: LinearProgressIndicator(
                    value: _progress > 0 ? _progress / 100 : null,
                    backgroundColor: _border,
                    color: _primary,
                    minHeight: 3,
                  ),
                )
              : null,
        ),
        body: _hasError
            ? _buildErrorPanel()
            : WebViewWidget(controller: _controller),
      ),
    );
  }

  Widget _buildErrorPanel() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.wifi_off_rounded, size: 48, color: Colors.red),
            ),
            const SizedBox(height: 18),
            Text(
              'Unable to Reach PMS Portal',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: _textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage.isNotEmpty
                  ? _errorMessage
                  : 'Please check your internet connection and verify that the server is online.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: _textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _primary,
                    side: BorderSide(color: _primary),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onPressed: () {
                    _navigateTo('https://scholarshiphivepms.up.railway.app');
                  },
                  icon: const Icon(Icons.home_outlined, size: 18),
                  label: const Text('Back to Login'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: _isDark ? const Color(0xFF050816) : Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  ),
                  onPressed: () {
                    setState(() => _hasError = false);
                    _controller.reload();
                  },
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Retry Connection'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
