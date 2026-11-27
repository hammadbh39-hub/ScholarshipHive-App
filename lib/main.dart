
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vapi/vapi.dart';

import 'firebase_options.dart';
import 'home_screen.dart';
import 'theme_controller.dart';
import 'floating_buttons_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'pms/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize PMS Push Notifications and FCM
  try {
    await PmsNotificationService.instance.initialize();
  } catch (e) {
    debugPrint('PMS Notification init error: $e');
  }

  // Initialize Vapi
  await VapiClient.platformInitialized.future;

  // Clear any PMS WebView cookies remaining from an ungracefully terminated session
  try {
    WebViewCookieManager().clearCookies().catchError((_) => false);
  } catch (_) {}

  runApp(const ScholarshipHiveApp());
}

// ======================================================================
// RAILWAY URLS
// ======================================================================

const String chatbotRailwayUrl =
    'https://web-production-02b1d.up.railway.app';

const String callingAgentRailwayUrl =
    'https://callingagent-production-ef22.up.railway.app/';

// ======================================================================
// APP
// ======================================================================

class ScholarshipHiveApp extends StatelessWidget {
  const ScholarshipHiveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, currentTheme, child) {
        return MaterialApp(
          navigatorKey: PmsNotificationService.navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'ScholarshipHive',
          navigatorObservers: [floatingButtonsRouteObserver],

          // LIGHT THEME
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF7F9FC),
            fontFamily: 'Arial',

            colorScheme: const ColorScheme.light(
              primary: Color(0xFF0B72B9),
              secondary: Color(0xFF7C3AED),
              surface: Colors.white,
              onPrimary: Colors.white,
              onSecondary: Colors.white,
              onSurface: Color(0xFF111827),
            ),

            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: Color(0xFF111827),
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: false,
              surfaceTintColor: Colors.transparent,
            ),

            cardTheme: CardThemeData(
              color: Colors.white,
              elevation: 2,
              shadowColor: Colors.black12,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            drawerTheme: const DrawerThemeData(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
            ),

            dividerTheme: const DividerThemeData(
              color: Color(0xFFE5E7EB),
              thickness: 1,
            ),

            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B72B9),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF0B72B9),
              ),
            ),

            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: const Color(0xFFF5F7FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF0B72B9),
                  width: 1.5,
                ),
              ),
            ),

            iconTheme: const IconThemeData(
              color: Color(0xFF0B72B9),
            ),
          ),

          // DARK THEME
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFF050816),
            fontFamily: 'Arial',

            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF00E5FF),
              secondary: Color(0xFF8B5CF6),
              surface: Color(0xFF0D1326),
              onPrimary: Color(0xFF050816),
              onSecondary: Colors.white,
              onSurface: Colors.white,
            ),

            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF050816),
              foregroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: false,
              surfaceTintColor: Colors.transparent,
            ),

            cardTheme: CardThemeData(
              color: const Color(0xFF0D1326),
              elevation: 3,
              shadowColor: const Color(0x3300E5FF),
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),

            drawerTheme: const DrawerThemeData(
              backgroundColor: Color(0xFF080D1D),
              surfaceTintColor: Colors.transparent,
            ),

            dividerTheme: const DividerThemeData(
              color: Color(0xFF25304A),
              thickness: 1,
            ),

            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00E5FF),
                foregroundColor: const Color(0xFF050816),
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF00E5FF),
              ),
            ),

            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: const Color(0xFF0D1326),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF25304A),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF25304A),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF00E5FF),
                  width: 1.5,
                ),
              ),
            ),

            iconTheme: const IconThemeData(
              color: Color(0xFF00E5FF),
            ),
          ),

          themeMode: currentTheme,

          // GLOBAL BUTTONS
          builder: (context, child) {
            return Stack(
              fit: StackFit.expand,
              children: [
                child ?? const SizedBox.shrink(),

                Positioned(
                  right: 16,
                  bottom: 92,
                  child: SafeArea(
                    child: ValueListenableBuilder<bool>(
                      valueListenable: GlobalFloatingButtonsController.isVisible,
                      builder: (context, isVisible, _) {
                        if (!isVisible) return const SizedBox.shrink();
                        return const GlobalCallingButton();
                      },
                    ),
                  ),
                ),

                Positioned(
                  right: 16,
                  bottom: 16,
                  child: SafeArea(
                    child: ValueListenableBuilder<bool>(
                      valueListenable: GlobalFloatingButtonsController.isVisible,
                      builder: (context, isVisible, _) {
                        if (!isVisible) return const SizedBox.shrink();
                        return const GlobalChatbot();
                      },
                    ),
                  ),
                ),
              ],
            );
          },

          home: const SplashScreen(),
        );
      },
    );
  }
}

// ======================================================================
// GLOBAL CALLING BUTTON
// ======================================================================

class GlobalCallingButton extends StatefulWidget {
  const GlobalCallingButton({super.key});

  @override
  State<GlobalCallingButton> createState() =>
      _GlobalCallingButtonState();
}

class _GlobalCallingButtonState extends State<GlobalCallingButton> {
  static const String _vapiPublicKey =
  String.fromEnvironment('VAPI_PUBLIC_KEY');

  static const String _vapiAssistantId =
  String.fromEnvironment('VAPI_ASSISTANT_ID');

  VapiClient? _vapi;
  dynamic _activeCall;
  StreamSubscription<dynamic>? _vapiSubscription;

  bool _isLoading = false;
  bool _isInCall = false;

  @override
  void initState() {
    super.initState();

    if (_vapiPublicKey.isNotEmpty) {
      _vapi = VapiClient(_vapiPublicKey);
    }
  }

  void _showCallMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _toggleCallingAgent() async {
    if (_isLoading) return;

    if (_isInCall) {
      await _endCall();
      return;
    }

    if (_vapiPublicKey.isEmpty || _vapiAssistantId.isEmpty) {
      _showCallMessage(
        'Vapi configuration missing. Run with VAPI_PUBLIC_KEY '
            'and VAPI_ASSISTANT_ID dart-defines.',
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final permission = await Permission.microphone.request();

      if (!permission.isGranted) {
        throw Exception(
          'Microphone permission denied. Allow microphone access '
              'in your device settings.',
        );
      }

      if (!mounted) return;

      final call = await _vapi!.start(
        assistantId: _vapiAssistantId,
      );

      _activeCall = call;

      await _vapiSubscription?.cancel();

      _vapiSubscription = call.onEvent.listen(
            (event) {
          if (!mounted) return;

          if (event.label == 'call-start') {
            setState(() {
              _isInCall = true;
              _isLoading = false;
            });

            _showCallMessage('Connected to your AI assistant.');
          } else if (event.label == 'call-end') {
            setState(() {
              _isInCall = false;
              _isLoading = false;
            });

            _showCallMessage('Call ended.');
          } else if (event.label == 'message') {
            debugPrint('Vapi event: ${event.value}');
          }
        },
        onError: (Object error) {
          if (!mounted) return;

          setState(() {
            _isInCall = false;
            _isLoading = false;
          });

          _showCallMessage('Vapi error: $error');
        },
      );

      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _isInCall = true;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _isInCall = false;
      });

      _showCallMessage('Could not start call: $error');
    }
  }

  Future<void> _endCall() async {
    if (_activeCall == null || _isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await _activeCall!.stop();
      await _vapiSubscription?.cancel();

      _vapiSubscription = null;

      _activeCall?.dispose();
      _activeCall = null;

      if (!mounted) return;

      setState(() {
        _isInCall = false;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      _showCallMessage('Could not end call: $error');
    }
  }

  @override
  void dispose() {
    _vapiSubscription?.cancel();
    _activeCall?.stop();
    _activeCall?.dispose();
    _vapi?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _toggleCallingAgent,
        borderRadius: BorderRadius.circular(50),
        child: Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark
                ? const Color(0xFF8B5CF6)
                : const Color(0xFF7C3AED),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C3AED).withOpacity(0.40),
                blurRadius: 20,
                spreadRadius: 3,
              ),
            ],
          ),
          child: _isLoading
              ? const Padding(
            padding: EdgeInsets.all(19),
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: Colors.white,
            ),
          )
              : Icon(
            _isInCall
                ? Icons.call_end_rounded
                : Icons.phone_in_talk_rounded,
            color: Colors.white,
            size: 29,
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// GLOBAL CHATBOT
// ======================================================================

class GlobalChatbot extends StatefulWidget {
  const GlobalChatbot({super.key});

  @override
  State<GlobalChatbot> createState() => _GlobalChatbotState();
}

class _GlobalChatbotState extends State<GlobalChatbot> {
  final TextEditingController messageController =
  TextEditingController();

  final ScrollController scrollController =
  ScrollController();

  final List<Map<String, String>> messages = [
    {
      'sender': 'bot',
      'message':
      'Hello 👋\nWelcome to ScholarshipHive.\nHow can I help you today?',
    },
  ];

  bool isOpen = false;
  bool isLoading = false;

  late String sessionId;

  @override
  void initState() {
    super.initState();

    sessionId =
    'scholarshiphive_${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<void> sendMessage() async {
    final String message = messageController.text.trim();

    if (message.isEmpty || isLoading) return;

    setState(() {
      messages.add({
        'sender': 'user',
        'message': message,
      });

      isLoading = true;
    });

    messageController.clear();
    _scrollToBottom();

    try {
      final response = await http.post(
        Uri.parse('$chatbotRailwayUrl/chat'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'message': message,
          'session_id': sessionId,
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final dynamic data = jsonDecode(response.body);

        String reply;

        if (data is Map<String, dynamic>) {
          if (data['response'] != null) {
            reply = data['response'].toString();
          } else if (data['reply'] != null) {
            reply = data['reply'].toString();
          } else if (data['answer'] != null) {
            reply = data['answer'].toString();
          } else if (data['message'] != null) {
            reply = data['message'].toString();
          } else if (data['content'] != null) {
            reply = data['content'].toString();
          } else {
            reply = response.body;
          }
        } else {
          reply = response.body;
        }

        setState(() {
          messages.add({
            'sender': 'bot',
            'message': reply,
          });

          isLoading = false;
        });
      } else {
        setState(() {
          messages.add({
            'sender': 'bot',
            'message': 'Server error: ${response.statusCode}',
          });

          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        messages.add({
          'sender': 'bot',
          'message': 'Unable to connect to the AI server.\n$e',
        });

        isLoading = false;
      });
    }

    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!scrollController.hasClients) return;

      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final double screenWidth = MediaQuery.sizeOf(context).width;

    final double chatWidth =
    screenWidth < 430 ? screenWidth - 32 : 370;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isOpen)
          Material(
            color: Colors.transparent,
            child: Container(
              width: chatWidth,
              height: 500,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF0D1326)
                    : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF25304A)
                      : const Color(0xFFE5E7EB),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 30,
                    spreadRadius: 2,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // HEADER
                  Container(
                    height: 70,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF111A33)
                          : const Color(0xFF0B72B9),
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(22),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.smart_toy_rounded,
                            color: Color(0xFF0B72B9),
                            size: 25,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ScholarshipHive AI',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Online • Ask me anything',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              isOpen = false;
                            });
                          },
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // MESSAGES
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.all(14),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final item = messages[index];
                        final bool isUser = item['sender'] == 'user';

                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth: chatWidth * 0.78,
                            ),
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 11,
                            ),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? (isDark
                                  ? const Color(0xFF00E5FF)
                                  : const Color(0xFF0B72B9))
                                  : (isDark
                                  ? const Color(0xFF17213D)
                                  : const Color(0xFFF1F5F9)),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              item['message'] ?? '',
                              style: TextStyle(
                                color: isUser
                                    ? (isDark
                                    ? const Color(0xFF050816)
                                    : Colors.white)
                                    : (isDark
                                    ? Colors.white
                                    : const Color(0xFF111827)),
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // LOADING
                  if (isLoading)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                    ),

                  // INPUT
                  Container(
                    padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF0A1021)
                          : const Color(0xFFF7F9FC),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(22),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: messageController,
                            minLines: 1,
                            maxLines: 3,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => sendMessage(),
                            decoration: InputDecoration(
                              hintText: 'Type your message...',
                              filled: true,
                              fillColor: isDark
                                  ? const Color(0xFF111A33)
                                  : Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding:
                              const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: isDark
                                ? const Color(0xFF00E5FF)
                                : const Color(0xFF0B72B9),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: isLoading ? null : sendMessage,
                            icon: Icon(
                              Icons.send_rounded,
                              color: isDark
                                  ? const Color(0xFF050816)
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

        // CHATBOT BUTTON
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              setState(() {
                isOpen = !isOpen;
              });
            },
            borderRadius: BorderRadius.circular(50),
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? const Color(0xFF00E5FF)
                    : const Color(0xFF0B72B9),
                boxShadow: [
                  BoxShadow(
                    color: (isDark
                        ? const Color(0xFF00E5FF)
                        : const Color(0xFF0B72B9))
                        .withOpacity(0.40),
                    blurRadius: 20,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: Icon(
                isOpen
                    ? Icons.keyboard_arrow_down_rounded
                    : Icons.smart_toy_rounded,
                color: isDark
                    ? const Color(0xFF050816)
                    : Colors.white,
                size: 31,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ======================================================================
// SPLASH SCREEN
// ======================================================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    FloatingButtonsRouteObserver.markRouteHidden(context);
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _controller.forward();

    _timer = Timer(
      const Duration(seconds: 4),
          () {
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            settings: const RouteSettings(name: '/home'),
            builder: (_) => const HomeScreen(),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050816),
      body: Stack(
        children: [
          // TOP GLOW
          Positioned(
            top: -140,
            left: -100,
            child: Container(
              width: 330,
              height: 330,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF00E5FF).withOpacity(0.08),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00E5FF).withOpacity(0.16),
                    blurRadius: 120,
                    spreadRadius: 30,
                  ),
                ],
              ),
            ),
          ),

          // BOTTOM GLOW
          Positioned(
            bottom: -150,
            right: -110,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF8B5CF6).withOpacity(0.08),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B5CF6).withOpacity(0.15),
                    blurRadius: 130,
                    spreadRadius: 35,
                  ),
                ],
              ),
            ),
          ),

          // MAIN SPLASH
          Center(
            child: FadeTransition(
              opacity: CurvedAnimation(
                parent: _controller,
                curve: Curves.easeIn,
              ),
              child: ScaleTransition(
                scale: CurvedAnimation(
                  parent: _controller,
                  curve: Curves.easeOutBack,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // LOGO
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF00E5FF),
                            Color(0xFF8B5CF6),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00E5FF)
                                .withOpacity(0.25),
                            blurRadius: 35,
                            spreadRadius: 3,
                          ),
                          BoxShadow(
                            color: const Color(0xFF8B5CF6)
                                .withOpacity(0.20),
                            blurRadius: 45,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Image.asset(
                            'assets/images/icon-1.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // APP NAME
                    const Text(
                      'ScholarshipHive',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),

                    const SizedBox(height: 7),

                    // SUBTITLE
                    const Text(
                      '  Edutancy',
                      style: TextStyle(
                        color: Color(0xFF00E5FF),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // LOADING
                    const SizedBox(
                      width: 32,
                      height: 32,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Color(0xFF00E5FF),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
