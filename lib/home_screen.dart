import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'login_screen.dart';
import 'scholarships_in_italy_screen.dart';
// import 'student_portal/student_portal_screen.dart';
import 'package:scholarship_hive/student_portal/student_portal_screen.dart';
import 'admin_screen.dart';
import 'pms/pms_portal_screen.dart';
import 'pms/screens/student_tasks_screen.dart';
import 'pms/screens/notification_center_screen.dart';
import 'theme_controller.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  // =========================================================
  // GLOBAL THEME CONTROLLER
  // Default = DARK MODE
  // =========================================================

  static final ValueNotifier<ThemeMode> themeMode =
  ValueNotifier<ThemeMode>(ThemeMode.light);

  static bool get isDark =>
      themeMode.value == ThemeMode.dark;

  static void toggleTheme() {
    themeMode.value = isDark
        ? ThemeMode.light
        : ThemeMode.dark;
    ThemeController.themeMode.value = themeMode.value;
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
  GlobalKey<ScaffoldState>();

  final ScrollController _universityController =
  ScrollController();

  Timer? _universityTimer;
  Timer? _loginPopupTimer;

  bool _loginPopupShown = false;

  // =========================================================
  // THEME
  // =========================================================

  bool get _isDark => HomeScreen.isDark;

  Color get neonBlue =>
      _isDark
          ? const Color(0xFF00E5FF)
          : const Color(0xFF0284C7);

  final Color neonPurple =
  const Color(0xFF8B5CF6);

  Color get darkBackground =>
      _isDark
          ? const Color(0xFF050816)
          : const Color(0xFFF4F7FB);

  Color get cardBackground =>
      _isDark
          ? const Color(0xFF0D1326)
          : Colors.white;

  Color get textPrimary =>
      _isDark
          ? Colors.white
          : const Color(0xFF0B1220);

  Color get textSecondary =>
      _isDark
          ? Colors.white70
          : const Color(0xFF334155);

  Color get textFaint =>
      _isDark
          ? Colors.white60
          : const Color(0xFF475569);

  Color get textMuted =>
      _isDark
          ? Colors.white54
          : const Color(0xFF64748B);

  Color get borderSoft =>
      _isDark
          ? Colors.white.withOpacity(0.08)
          : Colors.black.withOpacity(0.08);

  // =========================================================
  // THEME LISTENER
  // =========================================================

  void _themeChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();

    HomeScreen.themeMode.addListener(_themeChanged);

    // =========================================================
    // PARTNER UNIVERSITIES
    // =========================================================

    _universityTimer = Timer.periodic(
      const Duration(milliseconds: 35),
          (_) {
        if (!mounted ||
            !_universityController.hasClients) {
          return;
        }

        final maxScroll =
            _universityController.position.maxScrollExtent;

        final currentScroll =
            _universityController.offset;

        if (currentScroll <= 0) {
          _universityController.jumpTo(maxScroll);
        } else {
          _universityController.jumpTo(
            currentScroll - 0.7,
          );
        }
      },
    );

    // =========================================================
    // LOGIN / SIGN UP POPUP
    // =========================================================

    _loginPopupTimer = Timer(
      const Duration(seconds: 30),
          () {
        if (!mounted || _loginPopupShown) {
          return;
        }

        _loginPopupShown = true;

        _showLoginPopup();
      },
    );
  }

  @override
  void dispose() {
    HomeScreen.themeMode.removeListener(_themeChanged);

    _universityTimer?.cancel();
    _loginPopupTimer?.cancel();

    _universityController.dispose();

    super.dispose();
  }

  // =========================================================
  // LOGIN / SIGN UP POPUP
  // =========================================================

  void _showLoginPopup() {
    final Color neonBlue =
    const Color(0xFF00E5FF);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 24,
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(
              22,
              20,
              22,
              22,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF0D1326),
              borderRadius:
              BorderRadius.circular(28),
              border: Border.all(
                color:
                neonBlue.withOpacity(0.28),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color:
                  neonBlue.withOpacity(0.10),
                  blurRadius: 35,
                  spreadRadius: 3,
                ),
                BoxShadow(
                  color:
                  neonPurple.withOpacity(0.10),
                  blurRadius: 45,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Stack(
              children: [
                Padding(
                  padding:
                  const EdgeInsets.only(
                    top: 8,
                    right: 8,
                  ),
                  child: Column(
                    mainAxisSize:
                    MainAxisSize.min,
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape:
                          BoxShape.circle,
                          gradient:
                          const LinearGradient(
                            colors: [
                              Color(0xFF00E5FF),
                              Color(0xFF8B5CF6),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: neonBlue
                                  .withOpacity(
                                0.20,
                              ),
                              blurRadius: 25,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons
                              .person_rounded,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      const Text(
                        'Welcome to ScholarshipHive',
                        textAlign:
                        TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight:
                          FontWeight.w800,
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      const Text(
                        'Login or create an account to save your '
                            'applications, manage your profile, and get '
                            'a more personalised experience.',
                        textAlign:
                        TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      SizedBox(
                        width:
                        double.infinity,
                        height: 52,
                        child:
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(
                              dialogContext,
                            );

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const LoginScreen(),
                                settings: const RouteSettings(name: '/login'),
                              ),
                            );
                          },
                          style:
                          ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            neonBlue,
                            foregroundColor:
                            Colors.black,
                            elevation: 8,
                            shadowColor:
                            neonBlue
                                .withOpacity(
                              0.25,
                            ),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                15,
                              ),
                            ),
                          ),
                          child:
                          const Text(
                            'Login / Sign Up',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 11,
                      ),

                      SizedBox(
                        width:
                        double.infinity,
                        height: 50,
                        child:
                        OutlinedButton(
                          onPressed: () {
                            Navigator.pop(
                              dialogContext,
                            );
                          },
                          style:
                          OutlinedButton
                              .styleFrom(
                            foregroundColor:
                            Colors.white,
                            side: BorderSide(
                              color: Colors.white
                                  .withOpacity(
                                0.16,
                              ),
                            ),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                15,
                              ),
                            ),
                          ),
                          child:
                          const Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight:
                              FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      const Text(
                        'You can continue browsing as a guest.',
                        textAlign:
                        TextAlign.center,
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 0,
                  right: 0,
                  child: Material(
                    color:
                    Colors.transparent,
                    child: InkWell(
                      borderRadius:
                      BorderRadius.circular(
                        30,
                      ),
                      onTap: () {
                        Navigator.pop(
                          dialogContext,
                        );
                      },
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration:
                        BoxDecoration(
                          shape:
                          BoxShape.circle,
                          color: Colors.white
                              .withOpacity(
                            0.06,
                          ),
                          border: Border.all(
                            color: Colors.white
                                .withOpacity(
                              0.10,
                            ),
                          ),
                        ),
                        child: const Icon(
                          Icons
                              .close_rounded,
                          color:
                          Colors.white70,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> callAgent() async {
    final Uri url = Uri.parse(
      'tel:+923111101421',
    );

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      }
    } catch (_) {}
  }

  // =========================================================
  // WHATSAPP / BOOK APPOINTMENT
  // =========================================================

  Future<void> bookAppointment() async {
    const String phone =
        '923261980849';

    const String message =
        'Hello ScholarshipHive, I would like to book a free appointment for profile evaluation and counselling.';

    final String encodedMessage =
    Uri.encodeComponent(message);

    final Uri whatsappAppUrl =
    Uri.parse(
      'whatsapp://send?phone=$phone&text=$encodedMessage',
    );

    final Uri whatsappWebUrl =
    Uri.parse(
      'https://wa.me/$phone?text=$encodedMessage',
    );

    try {
      final bool openedApp =
      await launchUrl(
        whatsappAppUrl,
        mode:
        LaunchMode.externalApplication,
      );

      if (openedApp) {
        return;
      }
    } catch (_) {}

    try {
      await launchUrl(
        whatsappWebUrl,
        mode:
        LaunchMode.externalApplication,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'WhatsApp could not be opened. Please check WhatsApp installation or internet connection.',
          ),
        ),
      );
    }
  }

  // =========================================================
  // INSTAGRAM
  // =========================================================

  Future<void> openInstagram() async {
    const String username =
        'scholarshiphiveedutancy';

    final Uri appUrl = Uri.parse(
      'instagram://user?username=$username',
    );

    final Uri webUrl = Uri.parse(
      'https://www.instagram.com/$username/',
    );

    try {
      final bool openedApp =
      await launchUrl(
        appUrl,
        mode:
        LaunchMode.externalApplication,
      );

      if (openedApp) {
        return;
      }
    } catch (_) {}

    try {
      await launchUrl(
        webUrl,
        mode:
        LaunchMode.externalApplication,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Instagram could not be opened.',
          ),
        ),
      );
    }
  }

  // =========================================================
  // FACEBOOK
  // =========================================================

  Future<void> openFacebook() async {
    const String pageUsername =
        'AbdulWahabTBO';

    final Uri appUrl = Uri.parse(
      'fb://facewebmodal/f?href=https://www.facebook.com/$pageUsername/',
    );

    final Uri webUrl = Uri.parse(
      'https://www.facebook.com/$pageUsername/',
    );

    try {
      final bool openedApp =
      await launchUrl(
        appUrl,
        mode:
        LaunchMode.externalApplication,
      );

      if (openedApp) {
        return;
      }
    } catch (_) {}

    try {
      await launchUrl(
        webUrl,
        mode:
        LaunchMode.externalApplication,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Facebook could not be opened.',
          ),
        ),
      );
    }
  }

  // =========================================================
  // MAP
  // =========================================================

  Future<void> openMap(
      String query) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(query)}',
    );

    try {
      await launchUrl(
        url,
        mode:
        LaunchMode.externalApplication,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Google Maps could not be opened.',
          ),
        ),
      );
    }
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor:
      darkBackground,

      drawer: const AppDrawer(
        currentPage: 'Home',
      ),

      // =====================================================
      // APP BAR
      // =====================================================

      appBar: AppBar(
        backgroundColor:
        darkBackground,
        elevation: 0,
        scrolledUnderElevation: 0,

        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(
                Icons.menu_rounded,
                color: textPrimary,
                size: 30,
              ),
              onPressed: () {
                Scaffold.of(context)
                    .openDrawer();
              },
            );
          },
        ),

        // ===================================================
        // SCHOLARSHIPHIVE LOGO + NAME
        // ===================================================

        title: Row(
          children: [
            Image.asset(
              'assets/images/icon-1.png',
              width: 28,
              height: 28,
              fit: BoxFit.contain,
            ),

            const SizedBox(
              width: 6,
            ),

            Flexible(
              child: Text(
                'ScholarshipHive',
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 18,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              HomeScreen.toggleTheme();
            },
            icon: Icon(
              _isDark
                  ? Icons
                  .light_mode_rounded
                  : Icons
                  .dark_mode_rounded,
              color: textPrimary,
            ),
          ),

          IconButton(
            onPressed:
            bookAppointment,
            icon: Icon(
              Icons.chat_rounded,
              color: textPrimary,
            ),
          ),

          const SizedBox(
            width: 5,
          ),
        ],
      ),

      // =====================================================
      // BODY
      // =====================================================

      body: SingleChildScrollView(
        physics:
        const BouncingScrollPhysics(),

        child: Column(
          children: [
            _heroSection(),

            _sectionTitle(
              "Explore ScholarshipHive",
              "Everything you need for your international journey",
            ),

            _quickActions(),

            _sectionTitle(
              "Study Destinations",
              "Explore opportunities around the world",
            ),

            _countries(),

            _sectionTitle(
              "Meet Our Founder",
              "Leadership behind ScholarshipHive",
            ),

            _founderSection(),

            _sectionTitle(
              "Partner Universities",
              "Explore globally recognized universities",
            ),

            _universities(),

            _sectionTitle(
              "Our Offices",
              "Visit or contact our offices",
            ),

            _offices(),

            _contactSection(),

            const SizedBox(
              height: 110,
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // HERO
  // =========================================================

  Widget _heroSection() {
    return Container(
      width: double.infinity,
      margin:
      const EdgeInsets.all(16),
      padding:
      const EdgeInsets.all(24),

      decoration:
      BoxDecoration(
        borderRadius:
        BorderRadius.circular(30),

        gradient:
        LinearGradient(
          begin:
          Alignment.topLeft,
          end:
          Alignment.bottomRight,

          colors: _isDark
              ? const [
            Color(0xFF101B3A),
            Color(0xFF11102B),
            Color(0xFF061B27),
          ]
              : const [
            Color(0xFFE0F2FE),
            Color(0xFFEDE9FE),
            Color(0xFFE0F7FA),
          ],
        ),

        border: Border.all(
          color:
          const Color(0x3300E5FF),
        ),

        boxShadow: const [
          BoxShadow(
            color:
            Color(0x1400E5FF),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),

            decoration:
            BoxDecoration(
              color:
              neonBlue.withOpacity(
                0.10,
              ),

              borderRadius:
              BorderRadius.circular(
                30,
              ),

              border:
              Border.all(
                color:
                neonBlue.withOpacity(
                  0.35,
                ),
              ),
            ),

            child: Text(
              "YOUR FUTURE STARTS HERE",

              style: TextStyle(
                color: neonBlue,
                fontSize: 11,
                fontWeight:
                FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),

          const SizedBox(
            height: 22,
          ),

          Text(
            "Turn Your Study\nDreams Into Reality",

            style: TextStyle(
              color: textPrimary,
              fontSize: 34,
              height: 1.12,
              fontWeight:
              FontWeight.w800,
            ),
          ),

          const SizedBox(
            height: 16,
          ),

          Text(
            "Get expert guidance for scholarships, "
                "university admissions and visa applications.",

            style: TextStyle(
              color: textSecondary,
              fontSize: 15,
              height: 1.5,
            ),
          ),

          const SizedBox(
            height: 25,
          ),

          SizedBox(
            width: double.infinity,

            child:
            ElevatedButton.icon(
              onPressed:
              bookAppointment,

              icon:
              const Icon(
                Icons
                    .calendar_month_rounded,
              ),

              label:
              const Text(
                "Book Appointment",
              ),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                neonBlue,

                foregroundColor:
                Colors.black,

                padding:
                const EdgeInsets
                    .symmetric(
                  vertical: 15,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    15,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Center(
            child: Text(
              "Profile Evaluation & Counselling",

              style:
              TextStyle(
                color: textMuted,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SECTION TITLE
  // =========================================================

  Widget _sectionTitle(
      String title,
      String subtitle,
      ) {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        20,
        25,
        20,
        16,
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Text(
            title,

            style:
            TextStyle(
              color: textPrimary,
              fontSize: 23,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 5,
          ),

          Text(
            subtitle,

            style:
            TextStyle(
              color: textMuted,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // QUICK ACTIONS
  // =========================================================

  Widget _quickActions() {
    return SizedBox(
      height: 115,

      child: ListView(
        scrollDirection:
        Axis.horizontal,

        padding:
        const EdgeInsets.symmetric(
          horizontal: 16,
        ),

        children: [
          _quickCard(
            Icons.school_rounded,
            "Scholarships",
            neonBlue,
          ),

          // NEW: Student Portal shortcut.
          _quickCard(
            Icons.dashboard_customize_rounded,
            "Student Portal",
            neonBlue,
          ),

          // NEW: PMS Admin Portal shortcut.
          _quickCard(
            Icons.admin_panel_settings_rounded,
            "PMS Admin Portal",
            neonBlue,
          ),

          // PMS My Tasks shortcut.
          _quickCard(
            Icons.assignment_turned_in_rounded,
            "My Tasks",
            neonBlue,
          ),

          // PMS Notifications shortcut.
          _quickCard(
            Icons.notifications_active_rounded,
            "Notifications",
            neonPurple,
          ),

          _quickCard(
            Icons
                .flight_takeoff_rounded,
            "Study Visa",
            neonPurple,
          ),

          _quickCard(
            Icons.language_rounded,
            "Universities",
            Colors.tealAccent,
          ),

          _quickCard(
            Icons
                .support_agent_rounded,
            "Consultation",
            Colors.orangeAccent,
          ),
        ],
      ),
    );
  }

  // =========================================================
  // QUICK CARD
  // Scholarships card opens the Italy Scholarship page.
  // Student Portal card opens the Student Portal screen.
  // =========================================================

  Widget _quickCard(
      IconData icon,
      String title,
      Color color,
      ) {
    return InkWell(
      onTap: title == "Scholarships"
          ? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
            const ScholarshipsInItalyScreen(),
          ),
        );
      }
          : title == "Student Portal"
          ? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const StudentPortalScreen(
              studentName: 'Student',
            ),
          ),
        );
      }
          : title == "PMS Admin Portal"
          ? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const PmsPortalScreen(),
          ),
        );
      }
          : title == "My Tasks"
          ? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const StudentTasksScreen(),
          ),
        );
      }
          : title == "Notifications"
          ? () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const NotificationCenterScreen(),
          ),
        );
      }
          : null,

      borderRadius:
      BorderRadius.circular(20),

      child: Container(
        width: 125,

        margin:
        const EdgeInsets.only(
          right: 12,
        ),

        decoration:
        BoxDecoration(
          color: cardBackground,

          borderRadius:
          BorderRadius.circular(
            20,
          ),

          border:
          Border.all(
            color:
            color.withOpacity(
              0.25,
            ),
          ),
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              color: color,
              size: 32,
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              title,

              style:
              TextStyle(
                color: textPrimary,
                fontSize: 12,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // COUNTRIES
  // =========================================================

  Widget _countries() {
    final countries = [
      {
        "name": "Austria",
        "image":
        "assets/images/austria-1-scaled.jpg",
      },
      {
        "name": "Canada",
        "image":
        "assets/images/canada-scaled.jpg",
      },
      {
        "name": "Czech Republic",
        "image":
        "assets/images/czech-scaled.jpg",
      },
      {
        "name": "Estonia",
        "image":
        "assets/images/estonia-scaled.jpg",
      },
      {
        "name": "Finland",
        "image":
        "assets/images/finland-scaled.jpg",
      },
      {
        "name": "Lithuania",
        "image":
        "assets/images/Lithuania-scaled.jpg",
      },
    ];

    return SizedBox(
      height: 205,

      child:
      ListView.builder(
        scrollDirection:
        Axis.horizontal,

        padding:
        const EdgeInsets.symmetric(
          horizontal: 16,
        ),

        itemCount:
        countries.length,

        itemBuilder:
            (context, index) {
          return Container(
            width: 155,

            margin:
            const EdgeInsets.only(
              right: 14,
            ),

            decoration:
            BoxDecoration(
              borderRadius:
              BorderRadius.circular(
                20,
              ),

              border:
              Border.all(
                color:
                neonBlue.withOpacity(
                  0.18,
                ),
              ),
            ),

            clipBehavior:
            Clip.antiAlias,

            child:
            Stack(
              children: [
                Positioned.fill(
                  child:
                  Image.asset(
                    countries[index]
                    ["image"]!,
                    fit:
                    BoxFit.cover,

                    errorBuilder:
                        (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return Container(
                        color:
                        const Color(
                          0xFF17172A,
                        ),
                      );
                    },
                  ),
                ),

                Positioned.fill(
                  child:
                  Container(
                    decoration:
                    BoxDecoration(
                      gradient:
                      LinearGradient(
                        begin:
                        Alignment
                            .topCenter,
                        end:
                        Alignment
                            .bottomCenter,
                        colors: [
                          Colors
                              .transparent,

                          Colors.black
                              .withOpacity(
                            0.85,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  left: 14,
                  bottom: 14,

                  child: Text(
                    countries[index]
                    ["name"]!,

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // FOUNDER
  // =========================================================

  Widget _founderSection() {
    return Container(
      margin:
      const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      padding:
      const EdgeInsets.all(15),

      decoration:
      BoxDecoration(
        color: cardBackground,

        borderRadius:
        BorderRadius.circular(
          25,
        ),

        border:
        Border.all(
          color:
          neonPurple.withOpacity(
            0.30,
          ),
        ),

        boxShadow: [
          BoxShadow(
            color:
            neonPurple.withOpacity(
              0.08,
            ),
            blurRadius: 25,
          ),
        ],
      ),

      child: Column(
        children: [
          ClipRRect(
            borderRadius:
            BorderRadius.circular(
              20,
            ),

            child:
            Image.asset(
              "assets/images/Wahab-Bhai.jpg",
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,

              errorBuilder:
                  (
                  context,
                  error,
                  stackTrace,
                  ) {
                return Container(
                  height: 300,
                  color:
                  const Color(
                    0xFF17172A,
                  ),

                  child:
                  const Center(
                    child:
                    Icon(
                      Icons
                          .person_rounded,
                      color:
                      Color(
                        0xFF00E5FF,
                      ),
                      size: 90,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(
            height: 18,
          ),

          Text(
            "Muhammad Abdul Wahab",

            style:
            TextStyle(
              color:
              textPrimary,
              fontSize: 21,
              fontWeight:
              FontWeight.bold,
            ),

            textAlign:
            TextAlign.center,
          ),

          const SizedBox(
            height: 5,
          ),

          Text(
            "Founder & Director",

            style:
            TextStyle(
              color: neonBlue,
              fontSize: 14,
              fontWeight:
              FontWeight.w600,
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          Text(
            "Leading ScholarshipHive with a vision to "
                "help students achieve their international "
                "education goals.",

            textAlign:
            TextAlign.center,

            style:
            TextStyle(
              color:
              textFaint,
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(
            height: 18,
          ),

          Row(
            mainAxisAlignment:
            MainAxisAlignment
                .center,

            children: [
              _socialButton(
                Icons
                    .camera_alt_rounded,
                neonPurple,
                openInstagram,
              ),

              const SizedBox(
                width: 12,
              ),

              _socialButton(
                Icons.chat_rounded,
                const Color(
                  0xFF25D366,
                ),
                bookAppointment,
              ),

              const SizedBox(
                width: 12,
              ),

              _socialButton(
                Icons
                    .facebook_rounded,
                neonBlue,
                openFacebook,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialButton(
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,

      borderRadius:
      BorderRadius.circular(
        45,
      ),

      child: Container(
        width: 45,
        height: 45,

        decoration:
        BoxDecoration(
          color:
          color.withOpacity(
            0.10,
          ),

          shape:
          BoxShape.circle,

          border:
          Border.all(
            color:
            color.withOpacity(
              0.30,
            ),
          ),
        ),

        child: Icon(
          icon,
          color: color,
          size: 20,
        ),
      ),
    );
  }

  // =========================================================
  // PARTNER UNIVERSITIES
  // =========================================================

  Widget _universities() {
    final universities = [
      [
        "Harvard",
        "assets/images/Harvard-University.png",
      ],
      [
        "MIT",
        "assets/images/Massachusetts-Institute-of-Technology-MIT.png",
      ],
      [
        "Cambridge",
        "assets/images/University-of-Cambridge-scaled.png",
      ],
      [
        "Oxford",
        "assets/images/University-of-Oxford.png",
      ],
      [
        "Imperial College",
        "assets/images/Imperial-College-London-scaled.png",
      ],
      [
        "Tsinghua",
        "assets/images/Tsinghua-University.png",
      ],
    ];

    return SizedBox(
      height: 145,

      child:
      ListView.builder(
        controller:
        _universityController,

        physics:
        const NeverScrollableScrollPhysics(),

        scrollDirection:
        Axis.horizontal,

        itemCount:
        universities.length * 4,

        itemBuilder:
            (context, index) {
          final university =
          universities[
          index %
              universities.length];

          return Container(
            width: 130,

            margin:
            const EdgeInsets.only(
              left: 10,
              right: 4,
            ),

            padding:
            const EdgeInsets.all(
              15,
            ),

            decoration:
            BoxDecoration(
              color:
              cardBackground,

              borderRadius:
              BorderRadius.circular(
                18,
              ),

              border:
              Border.all(
                color:
                borderSoft,
              ),
            ),

            child:
            Column(
              mainAxisAlignment:
              MainAxisAlignment
                  .center,

              children: [
                Expanded(
                  child:
                  Image.asset(
                    university[1],
                    fit:
                    BoxFit.contain,

                    errorBuilder:
                        (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return const Icon(
                        Icons
                            .account_balance_rounded,
                        color:
                        Color(
                          0xFF00E5FF,
                        ),
                        size: 40,
                      );
                    },
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                Text(
                  university[0],

                  textAlign:
                  TextAlign.center,

                  style:
                  TextStyle(
                    color:
                    textPrimary,
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // OFFICES
  // =========================================================

  Widget _offices() {
    return Column(
      children: [
        _officeCard(
          'Lahore Office',
          '4, Block R, 3 Khayaban-e-Firdousi, '
              'Block R3, Phase 2 Johar Town, Lahore, 54782, Pakistan',
        ),

        _officeCard(
          'Islamabad Office',
          'P3CF+4CM Islamabad, Pakistan',
        ),

        _officeCard(
          'Minchinabad Office',
          '5H68+WMC Minchinabad, Pakistan',
        ),

        Container(
          margin:
          const EdgeInsets.fromLTRB(
            16,
            8,
            16,
            15,
          ),

          padding:
          const EdgeInsets.all(20),

          decoration:
          BoxDecoration(
            color:
            cardBackground,

            borderRadius:
            BorderRadius.circular(
              22,
            ),

            border:
            Border.all(
              color:
              neonBlue.withOpacity(
                .2,
              ),
            ),
          ),

          child:
          Column(
            children: [
              Icon(
                Icons
                    .phone_in_talk_rounded,
                color:
                neonBlue,
                size: 38,
              ),

              const SizedBox(
                height: 10,
              ),

              Text(
                'Contact Us Now',

                style:
                TextStyle(
                  color:
                  textPrimary,
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              Text(
                'Contact us now for profile evaluation & counselling',

                textAlign:
                TextAlign.center,

                style:
                TextStyle(
                  color:
                  textFaint,
                  fontSize: 13,
                ),
              ),

              const SizedBox(
                height: 16,
              ),

              GestureDetector(
                onTap:
                callAgent,

                child:
                Text(
                  'UAN: 03-111-101-421',

                  style:
                  TextStyle(
                    color:
                    textPrimary,
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              GestureDetector(
                onTap:
                bookAppointment,

                child:
                Text(
                  '+92 326 1980849',

                  style:
                  TextStyle(
                    color:
                    neonBlue,
                    fontSize: 17,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(
                height: 18,
              ),

              SizedBox(
                width:
                double.infinity,

                child:
                ElevatedButton.icon(
                  onPressed:
                  bookAppointment,

                  icon:
                  const Icon(
                    Icons
                        .chat_rounded,
                  ),

                  label:
                  const Text(
                    'WhatsApp Us Now',
                  ),

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(
                      0xFF25D366,
                    ),

                    foregroundColor:
                    Colors.white,

                    padding:
                    const EdgeInsets
                        .symmetric(
                      vertical: 15,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius
                          .circular(
                        15,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _officeCard(
      String title,
      String address,
      ) {
    return Container(
      margin:
      const EdgeInsets.fromLTRB(
        16,
        5,
        16,
        10,
      ),

      padding:
      const EdgeInsets.all(18),

      decoration:
      BoxDecoration(
        color:
        cardBackground,

        borderRadius:
        BorderRadius.circular(
          22,
        ),

        border:
        Border.all(
          color:
          borderSoft,
        ),
      ),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Container(
            width: 48,
            height: 48,

            decoration:
            BoxDecoration(
              color:
              neonBlue.withOpacity(
                .10,
              ),

              borderRadius:
              BorderRadius.circular(
                14,
              ),
            ),

            child:
            Icon(
              Icons.location_on_rounded,
              color:
              neonBlue,
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(
            child:
            Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [
                Text(
                  title,

                  style:
                  TextStyle(
                    color:
                    textPrimary,
                    fontSize: 17,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 7,
                ),

                Text(
                  address,

                  style:
                  TextStyle(
                    color:
                    textFaint,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                TextButton.icon(
                  onPressed: () {
                    openMap(address);
                  },

                  icon:
                  Icon(
                    Icons.map_rounded,
                    color:
                    neonBlue,
                    size: 18,
                  ),

                  label:
                  Text(
                    'Maps ↗',

                    style:
                    TextStyle(
                      color:
                      neonBlue,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CONTACT SECTION
  // =========================================================

  Widget _contactSection() {
    return Container(
      margin:
      const EdgeInsets.fromLTRB(
        16,
        20,
        16,
        0,
      ),

      padding:
      const EdgeInsets.all(22),

      decoration:
      BoxDecoration(
        color:
        cardBackground,

        borderRadius:
        BorderRadius.circular(
          25,
        ),
      ),

      child:
      Column(
        children: [
          const Icon(
            Icons
                .support_agent_rounded,
            color:
            Color(0xFF00E5FF),
            size:
            45,
          ),

          const SizedBox(
            height: 12,
          ),

          Text(
            "Need Personal Guidance?",

            style:
            TextStyle(
              color:
              textPrimary,
              fontSize:
              20,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 7,
          ),

          Text(
            "Contact us now for profile evaluation & counselling.",

            textAlign:
            TextAlign.center,

            style:
            TextStyle(
              color:
              textMuted,
              fontSize:
              13,
              height:
              1.5,
            ),
          ),

          const SizedBox(
            height: 18,
          ),

          SizedBox(
            width:
            double.infinity,

            child:
            ElevatedButton.icon(
              onPressed:
              bookAppointment,

              icon:
              const Icon(
                Icons
                    .calendar_month_rounded,
              ),

              label:
              const Text(
                "Book Appointment",
              ),

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                const Color(
                  0xFF25D366,
                ),

                foregroundColor:
                Colors.white,

                padding:
                const EdgeInsets
                    .symmetric(
                  vertical:
                  15,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    15,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          GestureDetector(
            onTap:
            callAgent,

            child:
            Text(
              "UAN: 03-111-101-421",

              style:
              TextStyle(
                color:
                textPrimary,
                fontSize:
                15,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(
            height: 7,
          ),

          GestureDetector(
            onTap:
            bookAppointment,

            child:
            const Text(
              "+92 326 1980849 • WhatsApp",

              style:
              TextStyle(
                color:
                Color(0xFF25D366),
                fontSize:
                14,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
