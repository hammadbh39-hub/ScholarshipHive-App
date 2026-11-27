import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'theme_controller.dart';

class IeltsTrainingScreen extends StatelessWidget {
  const IeltsTrainingScreen({super.key});

  static const Color navy = Color(0xFF06357D);
  static const Color blue = Color(0xFF0876D1);
  static const Color red = Color(0xFFE52A27);
  static const Color green = Color(0xFF07884C);
  static const Color purple = Color(0xFF8250C9);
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

  Future<void> registerWhatsApp() async {
    const String phone = '923261980849';

    const String message =
        'Hello ScholarshipHive, I would like to register for IELTS Training.';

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
  // GOOGLE MAPS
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

        final Color backgroundColor = isDark
            ? darkBackground
            : const Color(0xFFF7FAFF);

        final Color cardColor = isDark
            ? cardBackground
            : Colors.white;

        final Color primaryText = isDark
            ? Colors.white
            : const Color(0xFF10233F);

        final Color secondaryText = isDark
            ? Colors.white70
            : const Color(0xFF52677F);

        final Color alternateSection = isDark
            ? darkBackground
            : const Color(0xFFF3F8FD);

        return Scaffold(
          backgroundColor: backgroundColor,

          // ===================================================
          // APP BAR
          // ===================================================

          appBar: AppBar(
            backgroundColor: backgroundColor,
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
              'IELTS Training',
              style: TextStyle(
                color: primaryText,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            actions: [
              // =================================================
              // LIGHT / DARK MODE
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

              // =================================================
              // WHATSAPP
              // =================================================

              IconButton(
                onPressed: registerWhatsApp,
                icon: Icon(
                  Icons.chat_rounded,
                  color: primaryText,
                ),
              ),
            ],
          ),

          // ===================================================
          // BODY
          // ===================================================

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
                      40,
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'IELTS TRAINING PROGRAM',
                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.7,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          'Clear IELTS.\nReach higher.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 42,
                            height: 1.02,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 18),

                        Text(
                          'Complete and structured IELTS training at '
                              'ScholarshipHive Edutancy — designed to help you '
                              'understand the test format and excel in it with confidence, '
                              'whether you are aiming to study abroad, work internationally, '
                              'or settle in an English-speaking country.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 22),

                        ElevatedButton(
                          onPressed: registerWhatsApp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                          ),
                          child: const Text(
                            'Register on WhatsApp ↗',
                          ),
                        ),

                        const SizedBox(height: 25),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: Image.network(
                            'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ielts.png',
                            width: double.infinity,
                            height: 280,
                            fit: BoxFit.contain,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return Container(
                                height: 280,
                                color: isDark
                                    ? const Color(0xFF11182B)
                                    : const Color(0xFFEAF2FB),
                                child: const Center(
                                  child: Icon(
                                    Icons.menu_book_rounded,
                                    color: neonBlue,
                                    size: 75,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 25),

                        Row(
                          children: [
                            Expanded(
                              child: _heroInfo(
                                'All four modules covered',
                                'Listening · Reading · Writing · Speaking',
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: _heroInfo(
                                'Lahore · Islamabad · Minchinabad',
                                'Three office locations',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // WHY CHOOSE US
                  // =================================================

                  _section(
                    background: cardColor,
                    child: Column(
                      children: [
                        const Text(
                          'WHY CHOOSE US',
                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.7,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'What Makes Our\nIELTS Training Different',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 31,
                            height: 1.1,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'Expert coaching, flexible scheduling, and personalised '
                              'guidance — everything you need to prepare confidently '
                              'and achieve your target band.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 22),

                        _featureCard(
                          '⏱',
                          'Flexible Batch Timings',
                          'Morning, evening, and weekend batches designed to fit comfortably around your daily routine.',
                          blue,
                        ),

                        _featureCard(
                          '🎓',
                          'Qualified Instructor',
                          'Learn from an experienced and certified instructor covering all four IELTS modules in depth.',
                          red,
                        ),

                        _featureCard(
                          '▶',
                          'Recorded Sessions',
                          'Access recorded lectures for convenient revision and practice whenever you need them.',
                          green,
                        ),

                        _featureCard(
                          '◎',
                          'Confidence Building',
                          'Dedicated speaking practice sessions to build confidence and prepare you for the IELTS exam.',
                          purple,
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // PROGRAM
                  // =================================================

                  _section(
                    background: alternateSection,
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'OUR PROGRAM',
                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.6,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'What you get\nwhen you enroll.',
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 30,
                            height: 1.08,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Six core pillars of the ScholarshipHive IELTS training program, built for real results.',
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 22),

                        _programCard(
                          '📅',
                          'Multiple Batches',
                          'Choose from morning, evening, or weekend batches to fit your schedule.',
                        ),

                        _programCard(
                          '🖊️',
                          'Expert-Led Classes',
                          'Expert IELTS coaching for Listening, Reading, Writing, and Speaking.',
                        ),

                        _programCard(
                          '🎬',
                          'Recorded Lectures',
                          'Access recorded classes anytime to review lessons or catch up on missed sessions.',
                        ),

                        _programCard(
                          '💬',
                          'Unlimited Query Support',
                          'Ask questions at any stage of your preparation — no query goes unanswered.',
                        ),

                        _programCard(
                          '📝',
                          'Regular Mock Tests',
                          'Simulated exam practice that builds timing, accuracy, and exam-day confidence.',
                        ),

                        _programCard(
                          '🎯',
                          'High Band Focus',
                          'Personalised guidance and proven strategies to achieve your best IELTS score.',
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // WHY STUDENTS CHOOSE
                  // =================================================

                  _section(
                    background: alternateSection,
                    child: Column(
                      children: [
                        Text(
                          'Why students choose our IELTS training.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 25,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'A program built on the essentials — expert instruction, '
                              'flexible access, and the kind of focused practice that actually moves your score.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // LEARNER TYPES
                  // =================================================

                  _section(
                    background: cardColor,
                    child: Column(
                      children: [
                        Text(
                          'Designed for every kind of learner.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 20),

                        _learnerCard(
                          'Study Visa Applicants',
                          'Students applying to the UK, USA, Canada, Australia, or Europe who need a strong IELTS band for their university application.',
                        ),

                        _learnerCard(
                          'Working Professionals',
                          'Anyone applying for a work visa abroad who needs a strong IELTS score to meet employer or government requirements.',
                        ),

                        _learnerCard(
                          'Immigration Applicants',
                          'Individuals applying for immigration or permanent residency to English-speaking countries who require a certified band score.',
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // FAQ
                  // =================================================

                  _section(
                    background: alternateSection,
                    child: Column(
                      children: [
                        const Text(
                          'QUESTIONS, ANSWERED',
                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.6,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Less guesswork.\nBetter results.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 31,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Key details about the ScholarshipHive IELTS training program.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 18),

                        _faq(
                          'What batch timings are available?',
                          'Morning, evening, and weekend batches are available so you can join a session that fits around your routine and daily commitments.',
                        ),

                        _faq(
                          'Do I get access to recorded lectures?',
                          'Yes. Students get access to recorded lectures for revision and to catch up on missed sessions.',
                        ),

                        _faq(
                          'Which IELTS modules are covered?',
                          'The program covers all four IELTS modules: Listening, Reading, Writing, and Speaking.',
                        ),

                        _faq(
                          'Are mock tests included in the program?',
                          'Yes. Regular mock tests are included to help students improve timing, accuracy, and exam-day confidence.',
                        ),

                        _faq(
                          'Can I ask questions outside class hours?',
                          'Yes. Students can ask questions outside class hours and receive guidance throughout their preparation.',
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // FINAL CTA
                  // =================================================

                  _section(
                    background: cardColor,
                    child: Column(
                      children: [
                        Text(
                          'Ready to start your IELTS journey?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: primaryText,
                            fontSize: 27,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'IELTS is more than a test — it is the gateway to your future abroad. Register today and prepare with confidence.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 20),

                        ElevatedButton(
                          onPressed: registerWhatsApp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(35),
                            ),
                          ),
                          child: const Text(
                            'Register on WhatsApp ↗',
                          ),
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // OFFICES
                  // =================================================

                  _section(
                    background: alternateSection,
                    child: Column(
                      children: [
                        _mapRow(
                          '4, Block R, 3 Khayaban-e-Firdousi, '
                              'Block R3, Phase 2 Johar Town, '
                              'Lahore, 54782, Pakistan',
                        ),

                        _mapRow(
                          'P3CF+4CM Islamabad, Pakistan',
                        ),

                        _mapRow(
                          '5H68+WMC Minchinabad, Pakistan',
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
                        : const Color(0xFFEAF2FB),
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
                          'Have questions about studying abroad? Contact ScholarshipHive '
                              'Edutancy, trusted Study Abroad Consultants in Pakistan, today. '
                              'Our experienced consultants are ready to help you choose the '
                              'right university, scholarship, and visa pathway. Contact us today '
                              'to start your journey.',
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

  // =============================================================
  // HERO INFO
  // =============================================================

  Widget _heroInfo(
      String title,
      String subtitle,
      ) {
    final bool isDark = ThemeController.isDark;

    final Color cardColor = isDark
        ? cardBackground
        : Colors.white;

    final Color primaryText = isDark
        ? Colors.white
        : const Color(0xFF10233F);

    final Color secondaryText = isDark
        ? Colors.white70
        : const Color(0xFF52677F);

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: neonBlue.withOpacity(0.18),
        ),
      ),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: primaryText,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            subtitle,
            textAlign: TextAlign.center,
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

  // =============================================================
  // FEATURE CARD
  // =============================================================

  Widget _featureCard(
      String icon,
      String title,
      String description,
      Color color,
      ) {
    final bool isDark = ThemeController.isDark;

    final Color cardColor = isDark
        ? cardBackground
        : Colors.white;

    final Color primaryText = isDark
        ? Colors.white
        : const Color(0xFF10233F);

    final Color secondaryText = isDark
        ? Colors.white70
        : const Color(0xFF52677F);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 14,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(
              isDark ? 0.06 : 0.04,
            ),
            blurRadius: 18,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            icon,
            style: const TextStyle(
              fontSize: 27,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            title,
            style: TextStyle(
              color: primaryText,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            description,
            style: TextStyle(
              color: secondaryText,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // PROGRAM CARD
  // =============================================================

  Widget _programCard(
      String icon,
      String title,
      String description,
      ) {
    final bool isDark = ThemeController.isDark;

    final Color cardColor = isDark
        ? cardBackground
        : Colors.white;

    final Color primaryText = isDark
        ? Colors.white
        : const Color(0xFF10233F);

    final Color secondaryText = isDark
        ? Colors.white70
        : const Color(0xFF52677F);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: neonBlue.withOpacity(0.16),
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            icon,
            style: const TextStyle(
              fontSize: 26,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 16,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // LEARNER CARD
  // =============================================================

  Widget _learnerCard(
      String title,
      String description,
      ) {
    final bool isDark = ThemeController.isDark;

    final Color cardColor = isDark
        ? cardBackground
        : Colors.white;

    final Color primaryText = isDark
        ? Colors.white
        : const Color(0xFF10233F);

    final Color secondaryText = isDark
        ? Colors.white70
        : const Color(0xFF52677F);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 14,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: neonPurple.withOpacity(0.18),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: primaryText,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            description,
            style: TextStyle(
              color: secondaryText,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // FAQ
  // =============================================================

  Widget _faq(
      String question,
      String answer,
      ) {
    final bool isDark = ThemeController.isDark;

    final Color cardColor = isDark
        ? cardBackground
        : Colors.white;

    final Color primaryText = isDark
        ? Colors.white
        : const Color(0xFF10233F);

    final Color secondaryText = isDark
        ? Colors.white70
        : const Color(0xFF52677F);

    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: neonBlue.withOpacity(0.16),
        ),
      ),
      child: ExpansionTile(
        iconColor: neonBlue,
        collapsedIconColor: neonBlue,
        title: Text(
          question,
          style: TextStyle(
            color: primaryText,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              0,
              16,
              16,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                answer,
                style: TextStyle(
                  color: secondaryText,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // SECTION
  // =============================================================

  Widget _section({
    required Widget child,
    required Color background,
  }) {
    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.fromLTRB(
        20,
        32,
        20,
        32,
      ),
      child: child,
    );
  }

  // =============================================================
  // MAP ROW
  // =============================================================

  Widget _mapRow(
      String address,
      ) {
    final bool isDark = ThemeController.isDark;

    final Color cardColor = isDark
        ? cardBackground
        : Colors.white;

    final Color secondaryText = isDark
        ? Colors.white70
        : const Color(0xFF52677F);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: neonBlue.withOpacity(0.18),
        ),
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

  // =============================================================
  // GLOW CIRCLE
  // =============================================================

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
                    color: color.withOpacity(
                      widget.isDark ? 0.16 : 0.06,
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

  // =============================================================
  // BACKGROUND
  // =============================================================

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: widget.isDark
                ? IeltsTrainingScreen.darkBackground
                : const Color(0xFFF7FAFF),
          ),
        ),

        _glowCircle(
          color: IeltsTrainingScreen.neonBlue,
          size: 180,
          x: -90,
          y: 80,
        ),

        _glowCircle(
          color: IeltsTrainingScreen.neonPurple,
          size: 190,
          x: 280,
          y: 430,
        ),

        _glowCircle(
          color: IeltsTrainingScreen.neonBlue,
          size: 150,
          x: 250,
          y: 850,
        ),

        widget.child,
      ],
    );
  }
}
