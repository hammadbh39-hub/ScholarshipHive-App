import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'study_in_uk_screen.dart';
import 'study_china_screen.dart' as china;
import 'theme_controller.dart';
import 'study_in_germany_screen.dart';
import 'study_in_italy_screen.dart';
import 'study_in_france_screen.dart';
import 'study_in_czech_republic_screen.dart';
import 'study_in_austria_screen.dart';
import 'study_in_canada_screen.dart';
import 'study_in_lithuania_screen.dart';
import 'study_in_finland_screen.dart';
import 'study_in_estonia_screen.dart';
import 'study_in_south_korea_screen.dart';
import 'study_in_sweden_screen.dart';
import 'study_in_turkey_screen.dart';

class StudyVisaScreen extends StatelessWidget {
  const StudyVisaScreen({super.key});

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
  // DESTINATIONS
  // =========================================================

  final List<Map<String, String>> destinations = const [
    {
      'name': 'Study in UK',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/uk1.png',
    },
    {
      'name': 'Study in China',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/china1.png',
    },
    {
      'name': 'Study in Germany',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/germany1.png',
    },
    {
      'name': 'Study in Italy',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/italy1.png',
    },
    {
      'name': 'Study in France',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/france33.png',
    },
    {
      'name': 'Study in Czech Republic',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/czech-scaled.jpg',
    },
    {
      'name': 'Study in Austria',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Austria-scaled.jpg',
    },
    {
      'name': 'Study in Canada',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/canada-scaled.jpg',
    },
    {
      'name': 'Study in Lithuania',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/Lithuania-scaled.jpg',
    },
    {
      'name': 'Study in Finland',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/finland-scaled.jpg',
    },
    {
      'name': 'Study in Estonia',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/estonia1.png',
    },
    {
      'name': 'Study in South Korea',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/southkorea1.png',
    },
    {
      'name': 'Study in Sweden',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/sweden1.png',
    },
    {
      'name': 'Study in Turkey',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/turkey1.png',
    },
  ];

  // =========================================================
  // UNIVERSITIES
  // =========================================================

  final List<Map<String, String>> universities = const [
    {
      'name': 'Harvard University',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Harvard-University.png',
    },
    {
      'name': 'MIT',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    },
    {
      'name': 'Oxford',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Oxford.png',
    },
    {
      'name': 'Cambridge',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Cambridge-scaled.png',
    },
    {
      'name': 'Imperial College London',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Imperial-College-London-scaled.png',
    },
    {
      'name': 'Tsinghua University',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Tsinghua-University.png',
    },
    {
      'name': 'Monash University',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/monash-university-seeklogo.png',
    },
    {
      'name': 'Peking University',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/peking-university-seeklogo.png',
    },
    {
      'name': 'Princeton University',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/princeton-university-seeklogo.png',
    },
    {
      'name': 'University of Edinburgh',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-edinburgh-seeklogo.png',
    },
    {
      'name': 'Australian National University',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/australian-national-university-seeklogo.png',
    },
    {
      'name': 'University of Sydney',
      'image':
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-sydney-seeklogo.png',
    },
  ];

  // =========================================================
  // BOOK APPOINTMENT
  // =========================================================

  Future<void> bookAppointment() async {
    const String phone = '923261980849';

    const String message =
        'Hello ScholarshipHive, I would like to book a free appointment for Study Visa guidance.';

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
  // OPEN COUNTRY
  // =========================================================

  Future<void> openCountry(
      BuildContext context,
      String country,
      ) async {
    if (country == 'Study in UK') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const StudyInUKScreen(),
        ),
      );
      return;
    }

    // =======================================================
    // STUDY IN CHINA - OPEN INSIDE APP
    // =======================================================

    if (country == 'Study in China') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const china.StudyInChinaScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Germany') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInGermanyScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Italy') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInItalyScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in France') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInFranceScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Czech Republic') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInCzechRepublicScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Austria') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInAustriaScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Canada') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInCanadaScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Lithuania') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudyInLithuaniaScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Finland') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const StudyInFinlandScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Estonia') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const StudyInEstoniaScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in South Korea') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const StudyInSouthKoreaScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Sweden') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const StudyInSwedenScreen(),
        ),
      );
      return;
    }

    if (country == 'Study in Turkey') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const StudyInTurkeyScreen(),
        ),
      );
      return;
    }

    final Map<String, String> urls = {
      'Study in Germany':
      'https://scholarshiphiveedutancy.com/study-in-germany/',
      'Study in Italy':
      'https://scholarshiphiveedutancy.com/study-in-italy/',
      'Study in France':
      'https://scholarshiphiveedutancy.com/study-in-france/',
      'Study in Czech Republic':
      'https://scholarshiphiveedutancy.com/study-in-czech-republic/',
      'Study in Austria':
      'https://scholarshiphiveedutancy.com/study-in-austria/',
      'Study in Canada':
      'https://scholarshiphiveedutancy.com/study-in-canada/',
      'Study in Lithuania':
      'https://scholarshiphiveedutancy.com/study-in-lithuania/',
      'Study in Finland':
      'https://scholarshiphiveedutancy.com/study-in-finland/',
      'Study in Estonia':
      'https://scholarshiphiveedutancy.com/study-in-estonia/',
      'Study in South Korea':
      'https://scholarshiphiveedutancy.com/study-in-south-korea/',
      'Study in Sweden':
      'https://scholarshiphiveedutancy.com/study-in-sweden/',
      'Study in Turkey':
      'https://scholarshiphiveedutancy.com/study-in-turkey/',
    };

    final String? link = urls[country];

    if (link == null) return;

    try {
      await launchUrl(
        Uri.parse(link),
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
        isDark ? darkBackground : const Color(0xFFF7FAFE);

        final Color cardColor =
        isDark ? cardBackground : Colors.white;

        final Color alternateCardColor =
        isDark
            ? const Color(0xFF080D1C)
            : const Color(0xFFEFF5FB);

        final Color primaryText =
        isDark ? Colors.white : const Color(0xFF10233F);

        final Color secondaryText =
        isDark ? Colors.white70 : const Color(0xFF52657A);

        return Scaffold(
          backgroundColor: backgroundColor,

          // =====================================================
          // APP BAR
          // =====================================================

          appBar: AppBar(
            backgroundColor:
            isDark ? darkBackground : Colors.white,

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
              'Study Visa',
              style: TextStyle(
                color: primaryText,
                fontSize: 18,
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

              // =================================================
              // WHATSAPP
              // =================================================

              IconButton(
                onPressed: bookAppointment,
                icon: Icon(
                  Icons.chat_rounded,
                  color: isDark
                      ? Colors.white
                      : neonPurple,
                ),
              ),

              const SizedBox(width: 5),
            ],
          ),

          // =====================================================
          // NEON BACKGROUND
          // =====================================================

          body: _NeonBackground(
            isDark: isDark,

            child: SingleChildScrollView(
              physics:
              const BouncingScrollPhysics(),

              child: Column(
                children: [
                  // =================================================
                  // HERO
                  // =================================================

                  Container(
                    width: double.infinity,

                    color: cardColor,

                    padding:
                    const EdgeInsets.fromLTRB(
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
                            'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/study-visa.jpg',

                            width: double.infinity,
                            height: 220,

                            fit: BoxFit.cover,

                            errorBuilder:
                                (context, error, stackTrace) {
                              return Container(
                                height: 220,

                                color: isDark
                                    ? const Color(
                                  0xFF11182B,
                                )
                                    : const Color(
                                  0xFFE6EEF8,
                                ),

                                child: const Center(
                                  child: Icon(
                                    Icons
                                        .flight_takeoff_rounded,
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
                          'STUDY VISA SERVICES',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight:
                            FontWeight.bold,
                            letterSpacing: 1.7,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'Study Visa Services for International Students',

                          textAlign:
                          TextAlign.center,

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 30,
                            height: 1.1,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 14),

                        Text(
                          'Our study visa services help international students '
                              'navigate university admissions, student visa applications, '
                              'document preparation, SOP writing, scholarship guidance, '
                              'and interview preparation.',

                          textAlign:
                          TextAlign.center,

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 22),

                        Wrap(
                          spacing: 10,
                          runSpacing: 10,

                          alignment:
                          WrapAlignment.center,

                          children: [
                            ElevatedButton.icon(
                              onPressed:
                              bookAppointment,

                              icon: const Icon(
                                Icons.chat_rounded,
                                size: 18,
                              ),

                              label: const Text(
                                'Book Appointment',
                              ),

                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                red,

                                foregroundColor:
                                Colors.white,

                                padding:
                                const EdgeInsets
                                    .symmetric(
                                  horizontal: 20,
                                  vertical: 13,
                                ),

                                shape:
                                RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                    30,
                                  ),
                                ),
                              ),
                            ),

                            OutlinedButton.icon(
                              onPressed: callAgent,

                              icon: const Icon(
                                Icons.phone_rounded,
                                size: 18,
                              ),

                              label: const Text(
                                'Call 03111101421',
                              ),

                              style:
                              OutlinedButton.styleFrom(
                                foregroundColor:
                                isDark
                                    ? Colors.white
                                    : neonPurple,

                                side: BorderSide(
                                  color: neonBlue
                                      .withOpacity(
                                    0.45,
                                  ),
                                ),

                                padding:
                                const EdgeInsets
                                    .symmetric(
                                  horizontal: 20,
                                  vertical: 13,
                                ),

                                shape:
                                RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                    30,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // DESTINATIONS
                  // =================================================

                  _section(
                    background: cardColor,

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'DESTINATIONS',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight:
                            FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Where would you like to study?',

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 28,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Whether you want to study in the UK, Italy, Germany, '
                              'Malaysia, China, Denmark, or other international destinations, '
                              'we offer reliable and personalized support at every step.',

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 22),

                        GridView.builder(
                          shrinkWrap: true,

                          physics:
                          const NeverScrollableScrollPhysics(),

                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.95,
                          ),

                          itemCount:
                          destinations.length,

                          itemBuilder:
                              (context, index) {
                            final item =
                            destinations[index];

                            return GestureDetector(
                              onTap: () {
                                openCountry(
                                  context,
                                  item['name']!,
                                );
                              },

                              child: ClipRRect(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                  20,
                                ),

                                child: Stack(
                                  fit: StackFit.expand,

                                  children: [
                                    Image.network(
                                      item['image']!,
                                      fit: BoxFit.cover,

                                      errorBuilder:
                                          (
                                          context,
                                          error,
                                          stackTrace,
                                          ) {
                                        return Container(
                                          color: isDark
                                              ? const Color(
                                            0xFF11182B,
                                          )
                                              : const Color(
                                            0xFFE6EEF8,
                                          ),

                                          child:
                                          const Icon(
                                            Icons
                                                .public_rounded,
                                            color:
                                            neonBlue,
                                            size: 45,
                                          ),
                                        );
                                      },
                                    ),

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
                                              isDark
                                                  ? 0.80
                                                  : 0.60,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      left: 12,
                                      right: 12,
                                      bottom: 12,

                                      child: Text(
                                        item['name']!,

                                        style:
                                        const TextStyle(
                                          color:
                                          Colors.white,
                                          fontSize: 13,
                                          fontWeight:
                                          FontWeight
                                              .bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // PARTNER UNIVERSITIES
                  // =================================================

                  _section(
                    background:
                    alternateCardColor,

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'OUR PARTNER UNIVERSITIES',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight:
                            FontWeight.bold,
                            letterSpacing: 1.4,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'We collaborate with internationally recognized universities',

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 23,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 20),

                        GridView.builder(
                          shrinkWrap: true,

                          physics:
                          const NeverScrollableScrollPhysics(),

                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1,
                          ),

                          itemCount:
                          universities.length,

                          itemBuilder:
                              (context, index) {
                            final item =
                            universities[index];

                            return Container(
                              padding:
                              const EdgeInsets.all(
                                12,
                              ),

                              decoration:
                              BoxDecoration(
                                color: isDark
                                    ? cardBackground
                                    : Colors.white,

                                borderRadius:
                                BorderRadius
                                    .circular(
                                  18,
                                ),

                                border:
                                Border.all(
                                  color: neonBlue
                                      .withOpacity(
                                    0.16,
                                  ),
                                ),
                              ),

                              child: Column(
                                children: [
                                  Expanded(
                                    child:
                                    Image.network(
                                      item['image']!,
                                      fit: BoxFit
                                          .contain,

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
                                          neonBlue,
                                          size: 35,
                                        );
                                      },
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 6,
                                  ),

                                  Text(
                                    item['name']!,

                                    textAlign:
                                    TextAlign
                                        .center,

                                    maxLines: 2,

                                    overflow:
                                    TextOverflow
                                        .ellipsis,

                                    style: TextStyle(
                                      color:
                                      primaryText,
                                      fontSize: 10,
                                      fontWeight:
                                      FontWeight
                                          .w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // VISA PATHWAYS
                  // =================================================

                  _section(
                    background: cardColor,

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'VISA PATHWAYS',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight:
                            FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Find your perfect study destination',

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 27,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          'Choosing where to study abroad is more than a decision — '
                              'it’s the first step toward your future. We match you with '
                              'the ideal visa type and country based on your goals, '
                              'budget, and academic profile.',

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 20),

                        _visaCard(
                          '🎓',
                          'Student Visa',
                          isDark,
                          primaryText,
                        ),

                        _visaCard(
                          '🔄',
                          'Exchange Visitor Visa',
                          isDark,
                          primaryText,
                        ),

                        _visaCard(
                          '💼',
                          'Post-Study Work Visa',
                          isDark,
                          primaryText,
                        ),

                        _visaCard(
                          '👨‍👩‍👧',
                          'Dependent Visa',
                          isDark,
                          primaryText,
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // SUPPORT
                  // =================================================

                  _section(
                    background:
                    alternateCardColor,

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'END-TO-END SUPPORT',

                          style: TextStyle(
                            color: neonBlue,
                            fontSize: 11,
                            fontWeight:
                            FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          'Complete Student Visa Assistance, from Application to Approval.',

                          style: TextStyle(
                            color: primaryText,
                            fontSize: 25,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          'Our experienced consultants help students choose the right '
                              'study destinations, understand visa requirements, and complete '
                              'the application process smoothly — increasing your chances of visa success.',

                          style: TextStyle(
                            color: secondaryText,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 20),

                        _checkItem(
                          'University admissions guidance',
                          secondaryText,
                        ),

                        _checkItem(
                          'Student visa application support',
                          secondaryText,
                        ),

                        _checkItem(
                          'Document preparation & SOP writing',
                          secondaryText,
                        ),

                        _checkItem(
                          'Scholarship guidance',
                          secondaryText,
                        ),

                        _checkItem(
                          'Interview preparation',
                          secondaryText,
                        ),
                      ],
                    ),
                  ),

                  // =================================================
                  // OFFICE MAPS
                  // =================================================

                  _section(
                    background: cardColor,

                    child: Column(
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

                    padding:
                    const EdgeInsets.all(25),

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
                            fontWeight:
                            FontWeight.bold,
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
                            fontWeight:
                            FontWeight.bold,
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
  // SECTION
  // =========================================================

  Widget _section({
    required Widget child,
    required Color background,
  }) {
    return Container(
      width: double.infinity,

      color: background,

      padding:
      const EdgeInsets.fromLTRB(
        20,
        32,
        20,
        32,
      ),

      child: child,
    );
  }

  // =========================================================
  // VISA CARD
  // =========================================================

  Widget _visaCard(
      String icon,
      String title,
      bool isDark,
      Color primaryText,
      ) {
    return Container(
      width: double.infinity,

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
      const EdgeInsets.all(17),

      decoration:
      BoxDecoration(
        color: isDark
            ? cardBackground
            : const Color(0xFFF3F7FC),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: neonBlue.withOpacity(0.16),
        ),

        boxShadow: [
          BoxShadow(
            color: neonBlue.withOpacity(
              isDark ? 0.04 : 0.08,
            ),
            blurRadius: 15,
          ),
        ],
      ),

      child: Row(
        children: [
          Text(
            icon,

            style:
            const TextStyle(
              fontSize: 28,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              title,

              style:
              TextStyle(
                color: primaryText,
                fontSize: 16,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CHECK ITEM
  // =========================================================

  Widget _checkItem(
      String text,
      Color secondaryText,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 12,
      ),

      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          const Text(
            '✓',

            style: TextStyle(
              color: neonBlue,
              fontSize: 19,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              text,

              style:
              TextStyle(
                color: secondaryText,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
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
      width: double.infinity,

      margin:
      const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
      const EdgeInsets.all(15),

      decoration:
      BoxDecoration(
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

          const SizedBox(
            width: 10,
          ),

          Expanded(
            child: Text(
              address,

              style:
              TextStyle(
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

    _controller =
    AnimationController(
      vsync: this,

      duration:
      const Duration(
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

      builder:
          (context, child) {
        final double movement =
            math.sin(
              _controller.value *
                  math.pi *
                  2,
            ) *
                35;

        return Positioned(
          left:
          x + movement,
          top: y,

          child: IgnorePointer(
            child:
            Container(
              width: size,
              height: size,

              decoration:
              BoxDecoration(
                shape:
                BoxShape.circle,

                boxShadow: [
                  BoxShadow(
                    color:
                    color.withOpacity(
                      widget.isDark
                          ? 0.16
                          : 0.05,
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
  Widget build(
      BuildContext context,
      ) {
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
        // DARK MODE GLOWS
        // =====================================================

        if (widget.isDark)
          _glowCircle(
            color:
            const Color(0xFF00E5FF),
            size: 180,
            x: -90,
            y: 80,
          ),

        if (widget.isDark)
          _glowCircle(
            color:
            const Color(0xFF8B5CF6),
            size: 190,
            x: 280,
            y: 430,
          ),

        if (widget.isDark)
          _glowCircle(
            color:
            const Color(0xFF00E5FF),
            size: 150,
            x: 250,
            y: 850,
          ),

        // =====================================================
        // PAGE CONTENT
        // =====================================================

        widget.child,
      ],
    );
  }
}