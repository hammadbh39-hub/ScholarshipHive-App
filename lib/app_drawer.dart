import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'home_screen.dart';
import 'services_screen.dart';
import 'faq_screen.dart';
import 'about_us_screen.dart';
import 'scholarships_in_italy_screen.dart';
import 'team_screen.dart';
import 'privacy_policy_screen.dart';
import 'contact_screen.dart';
import 'pms/pms_portal_screen.dart';
import 'pms/screens/student_tasks_screen.dart';
import 'pms/screens/notification_center_screen.dart';

class AppDrawer extends StatelessWidget {
  final String currentPage;

  const AppDrawer({
    super.key,
    required this.currentPage,
  });

  static const Color drawerBackground =
  Color(0xFF080D1C);

  static const Color neonBlue =
  Color(0xFF00E5FF);

  static const Color neonPurple =
  Color(0xFF8B5CF6);

  // =========================================================
  // OPEN WEBSITE
  // =========================================================

  Future<void> _openWebsite(
      BuildContext context,
      String url,
      ) async {
    try {
      await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> _callAgent() async {
    try {
      await launchUrl(
        Uri.parse('tel:+923111101421'),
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

    try {
      final opened = await launchUrl(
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
  // INTERNAL PAGE
  // =========================================================

  void _openPage(
      BuildContext context,
      Widget page,
      ) {
    final navigator = Navigator.of(context);

    navigator.pop();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigator.push(
        MaterialPageRoute(
          builder: (_) => page,
        ),
      );
    });
  }

  // =========================================================
  // DRAWER ITEM
  // =========================================================

  Widget _item(
      BuildContext context,
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    final bool selected =
        currentPage == title;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: selected
            ? neonBlue.withOpacity(0.10)
            : Colors.transparent,
        borderRadius:
        BorderRadius.circular(14),
        border: selected
            ? Border.all(
          color:
          neonBlue.withOpacity(0.20),
        )
            : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: selected
              ? neonBlue
              : Colors.white70,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: selected
                ? Colors.white
                : Colors.white70,
            fontSize: 14,
            fontWeight: selected
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: selected
              ? neonBlue
              : Colors.white24,
          size: 13,
        ),
        onTap: onTap,
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: drawerBackground,
      child: SafeArea(
        child: Column(
          children: [
            // =================================================
            // HEADER
            // =================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                16,
                18,
                16,
                18,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    neonBlue.withOpacity(0.14),
                    neonPurple.withOpacity(0.14),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border(
                  bottom: BorderSide(
                    color:
                    neonBlue.withOpacity(0.10),
                  ),
                ),
              ),
              child: Row(
                children: [
                  // =========================================
                  // YOUR BLUE LOGO
                  // =========================================

                  Container(
                    width: 66,
                    height: 66,
                    padding:
                    const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color:
                      Colors.transparent,
                      borderRadius:
                      BorderRadius.circular(
                        16,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                          neonBlue.withOpacity(
                            0.18,
                          ),
                          blurRadius: 22,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Image.network(
                      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/icon-1-75x75.png',
                      width: 56,
                      height: 56,
                      fit: BoxFit.contain,
                      loadingBuilder: (
                          context,
                          child,
                          loadingProgress,
                          ) {
                        if (loadingProgress ==
                            null) {
                          return child;
                        }

                        return const Center(
                          child: SizedBox(
                            width: 23,
                            height: 23,
                            child:
                            CircularProgressIndicator(
                              strokeWidth: 2,
                              color: neonBlue,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (
                          context,
                          error,
                          stackTrace,
                          ) {
                        return const Icon(
                          Icons.school_rounded,
                          color: neonBlue,
                          size: 36,
                        );
                      },
                    ),
                  ),

                  const SizedBox(
                    width: 14,
                  ),

                  // =========================================
                  // BRAND NAME
                  // =========================================

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ScholarshipHive',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight:
                            FontWeight.w900,
                            letterSpacing:
                            -0.3,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Edutancy',
                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 12,
                            fontWeight:
                            FontWeight.w700,
                            letterSpacing:
                            0.4,
                          ),
                        ),

                        SizedBox(height: 7),

                        Text(
                          'Study Abroad • Scholarships • Visa',
                          maxLines: 1,
                          overflow:
                          TextOverflow.ellipsis,
                          style: TextStyle(
                            color:
                            Colors.white54,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // =================================================
            // MENU
            // =================================================

            Expanded(
              child: ListView(
                physics:
                const BouncingScrollPhysics(),
                padding:
                const EdgeInsets.symmetric(
                  vertical: 10,
                ),
                children: [
                  // =================================================
                  // HOME
                  // =================================================

                  _item(
                    context,
                    Icons.home_rounded,
                    'Home',
                        () {
                      Navigator.pop(context);

                      Navigator
                          .pushAndRemoveUntil(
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
                  // =================================================
                  // PMS PROCESSING PORTAL
                  // =================================================

                  _item(
                    context,
                    Icons.dashboard_customize_rounded,
                    'PMS Portal',
                    () {
                      _openPage(
                        context,
                        const PmsPortalScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // PMS MY TASKS
                  // =================================================

                  _item(
                    context,
                    Icons.assignment_turned_in_rounded,
                    'My Tasks',
                    () {
                      _openPage(
                        context,
                        const StudentTasksScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // PMS NOTIFICATIONS
                  // =================================================

                  _item(
                    context,
                    Icons.notifications_active_rounded,
                    'Notifications',
                    () {
                      _openPage(
                        context,
                        const NotificationCenterScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // SERVICES
                  // =================================================

                  _item(
                    context,
                    Icons
                        .miscellaneous_services_rounded,
                    'Services',
                        () {
                      _openPage(
                        context,
                        const ServicesScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // FAQ
                  // =================================================

                  _item(
                    context,
                    Icons.question_answer_rounded,
                    'FAQ',
                        () {
                      _openPage(
                        context,
                        const FAQScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // ABOUT US
                  // =================================================

                  _item(
                    context,
                    Icons.info_outline_rounded,
                    'About Us',
                        () {
                      _openPage(
                        context,
                        const AboutUsScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // EVENTS
                  // WEBSITE
                  // =================================================

                  _item(
                    context,
                    Icons.event_rounded,
                    'Events',
                        () {
                      Navigator.pop(context);

                      _openWebsite(
                        context,
                        'https://scholarshiphiveedutancy.com/events/',
                      );
                    },
                  ),

                  // =================================================
                  // SCHOLARSHIPS
                  // INTERNAL APP PAGE
                  // =================================================

                  _item(
                    context,
                    Icons.school_rounded,
                    'Scholarships',
                        () {
                      _openPage(
                        context,
                        const ScholarshipsInItalyScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // BLOG
                  // WEBSITE
                  // =================================================

                  _item(
                    context,
                    Icons.article_rounded,
                    'Blog',
                        () {
                      Navigator.pop(context);

                      _openWebsite(
                        context,
                        'https://scholarshiphiveedutancy.com/blog/',
                      );
                    },
                  ),

                  // =================================================
                  // TEAM
                  // INTERNAL APP PAGE
                  // =================================================

                  _item(
                    context,
                    Icons.groups_rounded,
                    'Team',
                        () {
                      _openPage(
                        context,
                        const TeamScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // PRIVACY POLICY
                  // INTERNAL APP PAGE
                  // =================================================

                  _item(
                    context,
                    Icons.privacy_tip_outlined,
                    'Privacy Policy',
                        () {
                      _openPage(
                        context,
                        const PrivacyPolicyScreen(),
                      );
                    },
                  ),

                  // =================================================
                  // CONTACT
                  // INTERNAL APP PAGE
                  // =================================================

                  _item(
                    context,
                    Icons.contact_phone_rounded,
                    'Contact',
                        () {
                      _openPage(
                        context,
                        const ContactScreen(),
                      );
                    },
                  ),
                ],
              ),
            ),

            // =================================================
            // CALL + WHATSAPP
            // =================================================

            Container(
              padding:
              const EdgeInsets.fromLTRB(
                14,
                10,
                14,
                14,
              ),
              decoration: BoxDecoration(
                color:
                const Color(0xFF070B18),
                border: Border(
                  top: BorderSide(
                    color:
                    neonBlue.withOpacity(0.10),
                  ),
                ),
              ),
              child: Row(
                children: [
                  // =================================================
                  // CALL AGENT
                  // =================================================

                  Expanded(
                    child:
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _callAgent();
                      },
                      icon: const Icon(
                        Icons.phone_rounded,
                        size: 17,
                      ),
                      label: const Text(
                        'Call Agent',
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
                          vertical: 13,
                        ),
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            14,
                          ),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 10,
                  ),

                  // =================================================
                  // WHATSAPP
                  // =================================================

                  Expanded(
                    child:
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _openWhatsApp();
                      },
                      icon: const Icon(
                        Icons.chat_rounded,
                        size: 17,
                      ),
                      label: const Text(
                        'WhatsApp',
                      ),
                      style:
                      OutlinedButton.styleFrom(
                        foregroundColor:
                        Colors.white,
                        side: BorderSide(
                          color:
                          neonPurple.withOpacity(
                            0.65,
                          ),
                        ),
                        padding:
                        const EdgeInsets
                            .symmetric(
                          vertical: 13,
                        ),
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            14,
                          ),
                        ),
                      ),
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