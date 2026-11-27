import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../home_screen.dart';
import '../services/pms_service.dart';

class PmsWebViewScreen extends StatefulWidget {
  final String? initialPath;

  const PmsWebViewScreen({super.key, this.initialPath});

  @override
  State<PmsWebViewScreen> createState() => _PmsWebViewScreenState();
}

class _PmsWebViewScreenState extends State<PmsWebViewScreen> {
  late final WebViewController _controller;
  int _progress = 0;
  bool _isLoading = true;
  String _currentUrl = '';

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
    _initWebView();
  }

  Future<void> _initWebView() async {
    final service = PmsService.instance;
    final user = service.currentUser;
    final path = widget.initialPath ?? (user?.isAdmin == true ? '/admin/index.php' : (user?.isStudent == true ? '/student/index.php' : '/officer/index.php'));
    final fullUrl = '${service.baseUrl}$path';
    _currentUrl = fullUrl;

    // Inject session cookie if available
    final cookie = service.sessionCookie;
    if (cookie != null && cookie.contains('=')) {
      try {
        final cookieManager = WebViewCookieManager();
        final parts = cookie.split(';')[0].split('=');
        final name = parts[0].trim();
        final val = parts[1].trim();
        final uri = Uri.parse(service.baseUrl);

        await cookieManager.setCookie(
          WebViewCookie(
            name: name,
            value: val,
            domain: uri.host,
            path: '/',
          ),
        );
      } catch (e) {
        debugPrint('[PmsWebViewScreen] Cookie injection warning: $e');
      }
    }

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(_cardBg)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (p) => setState(() => _progress = p),
          onPageStarted: (url) => setState(() {
            _isLoading = true;
            _currentUrl = url;
          }),
          onPageFinished: (url) => setState(() {
            _isLoading = false;
            _currentUrl = url;
          }),
        ),
      )
      ..loadRequest(Uri.parse(fullUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Live PMS Web Portal',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: _textPrimary),
            ),
            Text(
              _currentUrl,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10.5, color: _textSecondary),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Back',
            icon: Icon(Icons.arrow_back_ios_rounded, size: 18, color: _primary),
            onPressed: () async {
              if (await _controller.canGoBack()) {
                _controller.goBack();
              }
            },
          ),
          IconButton(
            tooltip: 'Forward',
            icon: Icon(Icons.arrow_forward_ios_rounded, size: 18, color: _primary),
            onPressed: () async {
              if (await _controller.canGoForward()) {
                _controller.goForward();
              }
            },
          ),
          IconButton(
            tooltip: 'Reload',
            icon: Icon(Icons.refresh_rounded, color: _primary),
            onPressed: () => _controller.reload(),
          ),
          IconButton(
            tooltip: 'Open in Browser',
            icon: Icon(Icons.open_in_browser_rounded, color: _primary),
            onPressed: () => launchUrl(Uri.parse(_currentUrl), mode: LaunchMode.externalApplication),
          ),
        ],
        bottom: _isLoading
            ? PreferredSize(
                preferredSize: const Size.fromHeight(3),
                child: LinearProgressIndicator(
                  value: _progress / 100.0,
                  backgroundColor: _border,
                  color: _primary,
                  minHeight: 3,
                ),
              )
            : null,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
