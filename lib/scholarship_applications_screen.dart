import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'home_screen.dart';
import 'services_screen.dart';
import 'study_visa_screen.dart';
import 'ielts_training_screen.dart';
import 'scholarship_applications_screen.dart';
import 'about_us_screen.dart';
import 'faq_screen.dart';
import 'contact_screen.dart';
import 'theme_controller.dart';

class ScholarshipApplicationsScreen extends StatelessWidget {
  const ScholarshipApplicationsScreen({super.key});

  // =========================================================
  // ORIGINAL COLORS
  // =========================================================

  static const Color navy = Color(0xFF06357D);
  static const Color blue = Color(0xFF0876D1);
  static const Color red = Color(0xFFE52A27);
  static const Color lightBackground = Color(0xFFF3F9FF);
  static const Color textColor = Color(0xFF45678E);

  // =========================================================
  // NEON THEME
  // =========================================================

  static const Color darkBackground = Color(0xFF050816);
  static const Color cardBackground = Color(0xFF0D1326);
  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonPurple = Color(0xFF8B5CF6);

  // =========================================================
  // WHATSAPP
  // =========================================================

  Future<void> openWhatsApp() async {
    const String phone = '923261980849';

    const String message =
        'Hello ScholarshipHive, I would like to know more about Scholarship Applications.';

    final String encodedMessage = Uri.encodeComponent(message);

    final Uri appUrl = Uri.parse(
      'whatsapp://send?phone=$phone&text=$encodedMessage',
    );

    final Uri webUrl = Uri.parse(
      'https://wa.me/$phone?text=$encodedMessage',
    );

    try {
      final bool opened = await launchUrl(
        appUrl,
        mode: LaunchMode.externalApplication,
      );

      if (opened) {
        return;
      }
    } catch (_) {}

    try {
      await launchUrl(
        webUrl,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> callAgent() async {
    final Uri url = Uri.parse(
      'tel:+923111101421',
    );

    try {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // OPEN MAP
  // =========================================================

  Future<void> openMap(String address) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}',
    );

    try {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, themeMode, child) {
        final bool isDark = themeMode == ThemeMode.dark;

        final Color backgroundColor =
        isDark ? darkBackground : Colors.white;

        final Color cardColor =
        isDark
            ? cardBackground
            : const Color(0xFFF3F7FC);

        final Color primaryText =
        isDark
            ? Colors.white
            : const Color(0xFF10233F);

        final Color secondaryText =
        isDark
            ? Colors.white70
            : const Color(0xFF52657A);

        final Color appBarColor =
        isDark ? darkBackground : Colors.white;

        return Scaffold(
          backgroundColor: backgroundColor,

          // =====================================================
          // APP BAR
          // =====================================================

          appBar: AppBar(
            backgroundColor: appBarColor,
            elevation: 0,

            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_rounded,
                color: primaryText,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            title: Text(
              'Scholarship Applications',
              style: TextStyle(
                color: primaryText,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            actions: [
              // =================================================
              // THEME TOGGLE
              // =================================================

              IconButton(
                onPressed: () {
                  ThemeController.toggleTheme();
                },
                tooltip: isDark
                    ? 'Switch to Light Mode'
                    : 'Switch to Dark Mode',
                icon: Icon(
                  isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: isDark
                      ? Colors.amber
                      : neonPurple,
                ),
              ),

              const SizedBox(width: 6),
            ],
          ),

          // =====================================================
          // BODY
          // =====================================================

          body: _NeonBackground(
            isDark: isDark,

            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              child: Column(
                children: [

                  // =================================================
                  // HERO
                  // =================================================

                  Container(
                    width: double.infinity,

                    color: cardColor,

                    padding: const EdgeInsets.fromLTRB(
                      20,
                      30,
                      20,
                      35,
                    ),

                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius:
                          BorderRadius.circular(24),

                          child: Image.network(
                            'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/scholarship-applications.jpg',

                            width: double.infinity,
                            height: 230,

                            fit: BoxFit.cover,

                            errorBuilder:
                                (context, error, stackTrace) {
                              return Container(
                                height: 230,

                                color: isDark
                                    ? const Color(0xFF11182B)
                                    : const Color(0xFFE6EEF8),

                                child: const Center(
                                  child: Icon(
                                    Icons.school_rounded,
                                    color: neonBlue,
                                    size: 70,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Text(
                          'SCHOLARSHIP APPLICATIONS',

                          textAlign: TextAlign.center,

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.8,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          'Coming Soon.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 34,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Get ready to be inspired.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 17,
                          ),
                        ),

                        const SizedBox(height: 25),

                        ElevatedButton.icon(
                          onPressed: openWhatsApp,

                          icon: const Icon(
                            Icons.chat_rounded,
                          ),

                          label: const Text(
                            'Call Us Now ↗',
                          ),

                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor: red,
                            foregroundColor: Colors.white,

                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 14,
                            ),

                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // TRUST STRIP
                  // =================================================

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(20),

                    color: isDark
                        ? darkBackground
                        : lightBackground,

                    child: Row(
                      children: [
                        Expanded(
                          child: _trustItem(
                            'For Pakistani Students',
                            'Trusted Study Abroad Consultants',
                            isDark,
                            primaryText,
                            secondaryText,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _trustItem(
                            'Lahore · Islamabad · Minchinabad',
                            'Three office locations',
                            isDark,
                            primaryText,
                            secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // CONTACT
                  // =================================================

                  _sectionContainer(
                    isDark: isDark,
                    background: cardColor,

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'HAVE QUESTIONS ABOUT STUDYING ABROAD?',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.4,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Contact ScholarshipHiveEdutancy.',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 27,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'Trusted Study Abroad Consultants in Pakistan. '
                              'Our experienced consultants are ready to help you '
                              'choose the right university, scholarship, and visa pathway. '
                              'Contact us today to start your journey.',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 25),

                        Text(
                          'Call us directly',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 7),

                        Text(
                          'Speak to our consultants and start your journey '
                              'to international education today.',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 12),

                        GestureDetector(
                          onTap: callAgent,

                          child: const Text(
                            '03111101421',
                            style: TextStyle(
                              color: neonBlue,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        Text(
                          'Follow us online',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 7),

                        Text(
                          'Stay updated with the latest scholarship opportunities '
                              'and consultancy news on our social channels.',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // EXPLORE
                  // =================================================

                  _sectionContainer(
                    isDark: isDark,
                    background: isDark
                        ? cardBackground
                        : const Color(0xFFEFF5FB),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'EXPLORE LINK',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.4,
                          ),
                        ),

                        const SizedBox(height: 9),

                        Text(
                          'Everything you need, right here.',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Navigate our services, learn about study visa pathways, '
                              'and reach out — all from one place.',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // =================================================
                        // CORE PAGES
                        // =================================================

                        _linkGroup(
                          context,
                          'Core Pages',
                          'Quick access to everything on the ScholarshipHive Edutancy website.',
                          [
                            // =================================================
                            // HOME - INTERNAL
                            // =================================================

                            _clickableLink(
                              'Home ↗',
                                  () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const HomeScreen(),
                                  ),
                                      (route) => false,
                                );
                              },
                            ),

                            // =================================================
                            // ABOUT US - INTERNAL APP
                            // =================================================

                            _clickableLink(
                              'About Us ↗',
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const AboutUsScreen(),
                                  ),
                                );
                              },
                            ),

                            // =================================================
                            // FAQ - INTERNAL APP
                            // =================================================

                            _clickableLink(
                              'FAQs ↗',
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const FAQScreen(),
                                  ),
                                );
                              },
                            ),

                            // =================================================
                            // CONTACT - INTERNAL APP
                            // =================================================

                            _clickableLink(
                              'Contact ↗',
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const ContactScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                          primaryText,
                          secondaryText,
                        ),

                        const SizedBox(height: 22),

                        // =================================================
                        // SERVICES - ALL INTERNAL
                        // =================================================

                        _linkGroup(
                          context,
                          'Services',
                          'Explore all the consultancy services we offer for Pakistani students.',
                          [
                            // =================================================
                            // STUDY VISA - INTERNAL
                            // =================================================

                            _clickableLink(
                              'Study Visa ↗',
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const StudyVisaScreen(),
                                  ),
                                );
                              },
                            ),

                            // =================================================
                            // SCHOLARSHIP APPLICATION - INTERNAL
                            // =================================================

                            _clickableLink(
                              'Scholarship Application ↗',
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const ScholarshipApplicationsScreen(),
                                  ),
                                );
                              },
                            ),

                            // =================================================
                            // IELTS TRAINING - INTERNAL
                            // =================================================

                            _clickableLink(
                              'IELTS Training ↗',
                                  () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                    const IeltsTrainingScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                          primaryText,
                          secondaryText,
                        ),

                        const SizedBox(height: 22),

                        // =================================================
                        // OFFICES
                        // =================================================

                        _linkGroup(
                          context,
                          'Offices',
                          'Visit us at any of our three locations across Pakistan.',
                          [
                            _clickableLink(
                              '1– Block R3, Phase 2, Johar Town, Lahore, Pakistan',
                                  () {
                                openMap(
                                  '4, Block R, 3 Khayaban-e-Firdousi, Block R3, Phase 2 Johar Town, Lahore, 54782, Pakistan',
                                );
                              },
                            ),

                            _clickableLink(
                              '2– P3CF+4CM Islamabad, Pakistan',
                                  () {
                                openMap(
                                  'P3CF+4CM Islamabad, Pakistan',
                                );
                              },
                            ),

                            _clickableLink(
                              '3– 5H68+WMC Minchinabad, Pakistan',
                                  () {
                                openMap(
                                  '5H68+WMC Minchinabad, Pakistan',
                                );
                              },
                            ),
                          ],
                          primaryText,
                          secondaryText,
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // OFFICE MAPS
                  // =================================================

                  _sectionContainer(
                    isDark: isDark,
                    background: cardColor,

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        _mapRow(
                          '4, Block R, 3 Khayaban-e-Firdousi, '
                              'Block R3, Phase 2 Johar Town, '
                              'Lahore, 54782, Pakistan',
                          isDark,
                          secondaryText,
                        ),

                        _mapRow(
                          'P3CF+4CM Islamabad, Pakistan',
                          isDark,
                          secondaryText,
                        ),

                        _mapRow(
                          '5H68+WMC Minchinabad, Pakistan',
                          isDark,
                          secondaryText,
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // FOOTER
                  // =================================================

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(25),

                    color: isDark
                        ? const Color(0xFF080D1C)
                        : const Color(0xFFE7EEF7),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        Text(
                          'ScholarshipHive Edutancy',

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Have questions about studying abroad? '
                              'Contact ScholarshipHive Edutancy, trusted Study Abroad '
                              'Consultants in Pakistan, today. Our experienced consultants '
                              'are ready to help you choose the right university, scholarship, '
                              'and visa pathway. Contact us today to start your journey.',

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          '03111101421',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // TRUST ITEM
  // =========================================================

  Widget _trustItem(
      String title,
      String subtitle,
      bool isDark,
      Color primaryText,
      Color secondaryText,
      ) {
    return Container(
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: isDark
            ? cardBackground
            : Colors.white,

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: neonBlue.withOpacity(0.20),
        ),

        boxShadow: [
          BoxShadow(
            color: neonBlue.withOpacity(
              isDark ? 0.05 : 0.10,
            ),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Text(
            title,

            style: TextStyle(
              color: primaryText,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            subtitle,

            style: TextStyle(
              color: secondaryText,
              fontSize: 11,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SECTION CONTAINER
  // =========================================================

  Widget _sectionContainer({
    required Widget child,
    required bool isDark,
    Color? background,
  }) {
    return Container(
      width: double.infinity,

      color: background ??
          (isDark
              ? cardBackground
              : Colors.white),

      padding: const EdgeInsets.fromLTRB(
        20,
        32,
        20,
        32,
      ),

      child: child,
    );
  }

  // =========================================================
  // CLICKABLE LINK
  // =========================================================

  Widget _clickableLink(
      String title,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,

      borderRadius:
      BorderRadius.circular(8),

      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 7,
        ),

        child: Row(
          children: [
            const Icon(
              Icons.arrow_forward_rounded,
              color: neonBlue,
              size: 16,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Text(
                title,

                style: const TextStyle(
                  color: neonBlue,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // LINK GROUP
  // =========================================================

  Widget _linkGroup(
      BuildContext context,
      String title,
      String description,
      List<Widget> links,
      Color primaryText,
      Color secondaryText,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: TextStyle(
            color: primaryText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          description,

          style: TextStyle(
            color: secondaryText,
            fontSize: 13,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 10),

        ...links,
      ],
    );
  }

  // =========================================================
  // MAP ROW
  // =========================================================

  Widget _mapRow(
      String address,
      bool isDark,
      Color secondaryText,
      ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: isDark
            ? cardBackground
            : const Color(0xFFF3F7FC),

        borderRadius:
        BorderRadius.circular(16),

        border: Border.all(
          color: neonBlue.withOpacity(0.18),
        ),

        boxShadow: [
          BoxShadow(
            color: neonPurple.withOpacity(
              isDark ? 0.04 : 0.08,
            ),
            blurRadius: 16,
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          const Icon(
            Icons.location_on_rounded,
            color: neonBlue,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              address,

              style: TextStyle(
                color: secondaryText,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),

          TextButton(
            onPressed: () {
              openMap(address);
            },

            child: const Text(
              'Maps ↗',

              style: TextStyle(
                color: neonBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// ANIMATED NEON BACKGROUND
// =============================================================

class _NeonBackground extends StatefulWidget {
  final Widget child;
  final bool isDark;

  const _NeonBackground({
    required this.child,
    required this.isDark,
  });

  @override
  State<_NeonBackground> createState() =>
      _NeonBackgroundState();
}

class _NeonBackgroundState
    extends State<_NeonBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        seconds: 8,
      ),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _glowCircle({
    required Color color,
    required double size,
    required double x,
    required double y,
  }) {
    return AnimatedBuilder(
      animation: _controller,

      builder: (context, child) {
        final double movement =
            math.sin(
              _controller.value *
                  math.pi *
                  2,
            ) *
                35;

        return Positioned(
          left: x + movement,
          top: y,

          child: IgnorePointer(
            child: Container(
              width: size,
              height: size,

              decoration: BoxDecoration(
                shape: BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color:
                    color.withOpacity(
                      widget.isDark ? 0.16 : 0.07,
                    ),

                    blurRadius: 100,

                    spreadRadius: 25,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // =====================================================
        // BACKGROUND
        // =====================================================

        Positioned.fill(
          child: Container(
            color: widget.isDark
                ? const Color(0xFF050816)
                : const Color(0xFFF7FAFE),
          ),
        ),

        // =====================================================
        // CYAN GLOW
        // =====================================================

        if (widget.isDark)
          _glowCircle(
            color: const Color(0xFF00E5FF),
            size: 180,
            x: -90,
            y: 80,
          ),

        // =====================================================
        // PURPLE GLOW
        // =====================================================

        if (widget.isDark)
          _glowCircle(
            color: const Color(0xFF8B5CF6),
            size: 190,
            x: 280,
            y: 430,
          ),

        // =====================================================
        // SECOND CYAN GLOW
        // =====================================================

        if (widget.isDark)
          _glowCircle(
            color: const Color(0xFF00E5FF),
            size: 150,
            x: 250,
            y: 850,
          ),

        // =====================================================
        // ACTUAL PAGE CONTENT
        // =====================================================

        widget.child,
      ],
    );
  }
}



