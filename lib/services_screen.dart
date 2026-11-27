import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'scholarship_applications_screen.dart';
import 'study_visa_screen.dart';
import 'ielts_training_screen.dart';
import 'theme_controller.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  // =========================================================
  // COLORS
  // =========================================================

  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonPurple = Color(0xFF8B5CF6);

  static const Color darkBackground = Color(0xFF050816);
  static const Color darkCardBackground = Color(0xFF0D1326);

  static const Color lightBackground = Color(0xFFF5F8FC);
  static const Color lightCardBackground = Colors.white;

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> _callAgent() async {
    final Uri uri = Uri.parse(
      'tel:+923111101421',
    );

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // WHATSAPP
  // =========================================================

  Future<void> _openWhatsApp() async {
    const String phone = '923261980849';

    const String message =
        'Hello ScholarshipHive, I would like to contact ScholarshipHive Edutancy.';

    final String encodedMessage =
    Uri.encodeComponent(message);

    final Uri appUrl = Uri.parse(
      'whatsapp://send?phone=$phone&text=$encodedMessage',
    );

    final Uri webUrl = Uri.parse(
      'https://wa.me/$phone?text=$encodedMessage',
    );

    // Try WhatsApp App first
    try {
      final bool opened = await launchUrl(
        appUrl,
        mode: LaunchMode.externalApplication,
      );

      if (opened) {
        return;
      }
    } catch (_) {}

    // Fallback to browser
    try {
      await launchUrl(
        webUrl,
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
        final bool isDark =
            themeMode == ThemeMode.dark;

        final Color backgroundColor =
        isDark
            ? darkBackground
            : lightBackground;

        final Color cardColor =
        isDark
            ? darkCardBackground
            : lightCardBackground;

        final Color primaryText =
        isDark
            ? Colors.white
            : const Color(0xFF111827);

        final Color secondaryText =
        isDark
            ? Colors.white70
            : const Color(0xFF64748B);

        return Scaffold(
          backgroundColor: backgroundColor,

          // =====================================================
          // DRAWER
          // =====================================================

          drawer: const AppDrawer(
            currentPage: 'Services',
          ),

          // =====================================================
          // APP BAR
          // =====================================================

          appBar: AppBar(
            backgroundColor: backgroundColor,
            elevation: 0,

            leading: Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(
                    Icons.menu_rounded,
                    color: primaryText,
                    size: 30,
                  ),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),

            title: Row(
              children: [
                const Icon(
                  Icons.miscellaneous_services_rounded,
                  color: neonBlue,
                  size: 27,
                ),

                const SizedBox(width: 8),

                Text(
                  'Our Services',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            // ===================================================
            // PHONE + WHATSAPP + THEME
            // ===================================================

            actions: [
              IconButton(
                onPressed: _callAgent,
                tooltip: 'Call Agent',
                icon: const Icon(
                  Icons.call_rounded,
                  color: neonBlue,
                ),
              ),

              IconButton(
                onPressed: _openWhatsApp,
                tooltip: 'WhatsApp',
                icon: const Icon(
                  Icons.chat_rounded,
                  color: neonPurple,
                ),
              ),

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

              const SizedBox(width: 4),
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

                // =================================================
                // HERO
                // =================================================

                Container(
                  width: double.infinity,

                  margin:
                  const EdgeInsets.all(16),

                  padding:
                  const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    borderRadius:
                    BorderRadius.circular(30),

                    gradient: isDark
                        ? const LinearGradient(
                      begin:
                      Alignment.topLeft,
                      end:
                      Alignment.bottomRight,
                      colors: [
                        Color(0xFF101B3A),
                        Color(0xFF11102B),
                        Color(0xFF061B27),
                      ],
                    )
                        : const LinearGradient(
                      begin:
                      Alignment.topLeft,
                      end:
                      Alignment.bottomRight,
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xFFF0F9FF),
                        Color(0xFFF5F3FF),
                      ],
                    ),

                    border: Border.all(
                      color: neonBlue.withOpacity(
                        isDark ? 0.25 : 0.30,
                      ),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: neonBlue.withOpacity(
                          isDark ? 0.05 : 0.08,
                        ),
                        blurRadius: 30,
                        spreadRadius: 2,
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
                            isDark ? 0.10 : 0.08,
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

                        child: const Text(
                          'SCHOLARSHIPHIVE SERVICES',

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
                        height: 18,
                      ),

                      Text(
                        'Professional Guidance\nFor Your Study Journey',

                        style: TextStyle(
                          color: primaryText,
                          fontSize: 30,
                          height: 1.15,
                          fontWeight:
                          FontWeight.w800,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Text(
                        'Select a service to view its complete information.',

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
                // SCHOLARSHIP APPLICATIONS
                // =================================================

                _serviceCard(
                  context: context,

                  title:
                  'Scholarship Applications',

                  description:
                  'Get support for scholarship applications, university admissions, and student visas.',

                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/scholarship-applications.jpg',

                  icon:
                  Icons.school_rounded,

                  cardColor: cardColor,

                  primaryText: primaryText,

                  secondaryText:
                  secondaryText,

                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const ScholarshipApplicationsScreen(),
                      ),
                    );
                  },
                ),

                // =================================================
                // STUDY VISA
                // =================================================

                _serviceCard(
                  context: context,

                  title:
                  'Study Visa',

                  description:
                  'University admissions, visa applications, SOP writing, scholarships and interview preparation.',

                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/study-visa.jpg',

                  icon:
                  Icons.flight_takeoff_rounded,

                  cardColor: cardColor,

                  primaryText: primaryText,

                  secondaryText:
                  secondaryText,

                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const StudyVisaScreen(),
                      ),
                    );
                  },
                ),

                // =================================================
                // IELTS TRAINING
                // =================================================

                _serviceCard(
                  context: context,

                  title:
                  'IELTS Training',

                  description:
                  'Expert instructors, flexible classes, mock tests, recorded sessions and complete IELTS preparation.',

                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ielts.png',

                  icon:
                  Icons.menu_book_rounded,

                  cardColor: cardColor,

                  primaryText: primaryText,

                  secondaryText:
                  secondaryText,

                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                        const IeltsTrainingScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // SERVICE CARD
  // =========================================================

  Widget _serviceCard({
    required BuildContext context,
    required String title,
    required String description,
    required String image,
    required IconData icon,
    required VoidCallback onTap,
    required Color cardColor,
    required Color primaryText,
    required Color secondaryText,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,

      borderRadius:
      BorderRadius.circular(22),

      child: Container(
        margin:
        const EdgeInsets.fromLTRB(
          16,
          6,
          16,
          12,
        ),

        decoration: BoxDecoration(
          color: cardColor,

          borderRadius:
          BorderRadius.circular(22),

          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(
              0.08,
            )
                : neonBlue.withOpacity(
              0.15,
            ),
          ),

          boxShadow: [
            BoxShadow(
              color: neonBlue.withOpacity(
                isDark ? 0.025 : 0.06,
              ),
              blurRadius: 20,
              spreadRadius: 1,
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            // =================================================
            // IMAGE
            // =================================================

            ClipRRect(
              borderRadius:
              const BorderRadius.vertical(
                top: Radius.circular(22),
              ),

              child: Image.network(
                image,

                height: 175,

                width: double.infinity,

                fit: BoxFit.cover,

                errorBuilder:
                    (
                    context,
                    error,
                    stackTrace,
                    ) {
                  return Container(
                    height: 175,

                    color: isDark
                        ? const Color(0xFF17172A)
                        : const Color(0xFFE8F4F8),

                    child: Center(
                      child: Icon(
                        icon,
                        color: neonBlue,
                        size: 55,
                      ),
                    ),
                  );
                },

                loadingBuilder:
                    (
                    context,
                    child,
                    loadingProgress,
                    ) {
                  if (loadingProgress ==
                      null) {
                    return child;
                  }

                  return Container(
                    height: 175,

                    color: isDark
                        ? const Color(0xFF17172A)
                        : const Color(0xFFE8F4F8),

                    child: const Center(
                      child:
                      CircularProgressIndicator(
                        color: neonBlue,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
              ),
            ),

            // =================================================
            // CARD CONTENT
            // =================================================

            Padding(
              padding:
              const EdgeInsets.all(17),

              child: Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Container(
                    padding:
                    const EdgeInsets.all(
                      10,
                    ),

                    decoration:
                    BoxDecoration(
                      color:
                      neonBlue.withOpacity(
                        isDark ? 0.10 : 0.08,
                      ),

                      borderRadius:
                      BorderRadius.circular(
                        12,
                      ),

                      border:
                      Border.all(
                        color:
                        neonBlue.withOpacity(
                          0.20,
                        ),
                      ),
                    ),

                    child: Icon(
                      icon,
                      color: neonBlue,
                    ),
                  ),

                  const SizedBox(
                    width: 14,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          title,

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 17,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 6,
                        ),

                        Text(
                          description,

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(
                          height: 12,
                        ),

                        const Row(
                          children: [
                            Text(
                              'View Details',

                              style:
                              TextStyle(
                                color:
                                neonBlue,
                                fontSize: 12,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            SizedBox(
                              width: 6,
                            ),

                            Icon(
                              Icons
                                  .arrow_forward_rounded,
                              color:
                              neonBlue,
                              size: 17,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}