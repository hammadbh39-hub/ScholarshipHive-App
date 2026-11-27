import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'app_drawer.dart';
import 'theme_controller.dart';

// =============================================================
// GLOBAL COLORS
// =============================================================

const Color darkBackground = Color(0xFF050816);
const Color cardBackground = Color(0xFF0D1326);
const Color neonBlue = Color(0xFF00E5FF);
const Color neonPurple = Color(0xFF8B5CF6);
const Color textWhite = Color(0xFFF7FBFF);
const Color mutedText = Color(0xFFB9C7DE);

// =============================================================
// ABOUT US SCREEN
// =============================================================

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _backgroundController;

  @override
  void initState() {
    super.initState();

    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  // =============================================================
  // WHATSAPP
  // =============================================================

  Future<void> _openWhatsApp() async {
    const String phone = '923261980849';

    const String message =
        'Hello ScholarshipHive, I would like to contact ScholarshipHive Edutancy.';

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

  // =============================================================
  // CALL
  // =============================================================

  Future<void> _callAgent() async {
    try {
      await launchUrl(
        Uri.parse('tel:+923111101421'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =============================================================
  // OPEN MAP
  // =============================================================

  Future<void> _openMap(String url) async {
    try {
      await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =============================================================
  // BOOK CONSULTATION
  // =============================================================

  Future<void> _bookConsultation() async {
    await _openWhatsApp();
  }

  // =============================================================
  // SECTION CARD
  // =============================================================

  Widget _sectionCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(20),
  }) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: isDark
            ? cardBackground.withOpacity(0.84)
            : Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: neonBlue.withOpacity(
            isDark ? 0.10 : 0.16,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: neonBlue.withOpacity(
              isDark ? 0.04 : 0.07,
            ),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: child,
    );
  }

  // =============================================================
  // IMAGE
  // =============================================================

  Widget _networkImage(
      String url, {
        double? height,
        double? width,
        BorderRadius borderRadius =
        const BorderRadius.all(Radius.circular(22)),
        BoxFit fit = BoxFit.cover,
      }) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        height: height,
        width: width,
        fit: fit,
        loadingBuilder: (
            context,
            child,
            loadingProgress,
            ) {
          if (loadingProgress == null) {
            return child;
          }

          return Container(
            height: height,
            width: width,
            color: isDark
                ? const Color(0xFF11182B)
                : const Color(0xFFEAF2F8),
            child: const Center(
              child: CircularProgressIndicator(
                color: neonBlue,
                strokeWidth: 2,
              ),
            ),
          );
        },
        errorBuilder: (
            context,
            error,
            stackTrace,
            ) {
          return Container(
            height: height,
            width: width,
            color: isDark
                ? const Color(0xFF11182B)
                : const Color(0xFFEAF2F8),
            child: const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: neonBlue,
                size: 50,
              ),
            ),
          );
        },
      ),
    );
  }

  // =============================================================
  // HERO
  // =============================================================

  Widget _buildHero() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        18,
        16,
        10,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.all(18),
        child: LayoutBuilder(
          builder: (
              context,
              constraints,
              ) {
            final bool wide = constraints.maxWidth >= 760;

            final Widget content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: neonBlue.withOpacity(
                      isDark ? 0.08 : 0.10,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: neonBlue.withOpacity(0.28),
                    ),
                  ),
                  child: const Text(
                    'ABOUT US',
                    style: TextStyle(
                      color: neonBlue,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.7,
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                Text(
                  'Committed\nto your global\nsuccess.',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 38,
                    height: 1.05,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1,
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  'At ScholarshipHive Edutancy, our study abroad '
                      'consultancy helps students explore global education '
                      'opportunities with affordable, reliable, and '
                      'personalised guidance. We believe financial constraints '
                      'should never hinder your dreams, which is why we provide '
                      'high-quality educational and visa support.',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 15,
                    height: 1.65,
                  ),
                ),

                const SizedBox(height: 22),

                SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: _bookConsultation,
                    icon: const Icon(
                      Icons.arrow_forward_rounded,
                    ),
                    label: const Text(
                      'Book a Consultation',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: neonBlue,
                      foregroundColor: darkBackground,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _miniInfo(
                      'Trusted consultancy',
                      'Study abroad, scholarships & visa guidance',
                    ),
                    _miniInfo(
                      'Lahore · Islamabad · Minchinabad',
                      'Three office locations',
                    ),
                  ],
                ),
              ],
            );

            final Widget image = Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: neonBlue.withOpacity(0.12),
                    blurRadius: 30,
                    spreadRadius: 2,
                  ),
                  BoxShadow(
                    color: neonPurple.withOpacity(0.10),
                    blurRadius: 45,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: _networkImage(
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-15-2026-07_11_06-AM.png',
                height: wide ? 440 : 280,
                width: double.infinity,
                borderRadius: BorderRadius.circular(26),
              ),
            );

            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: content,
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: image,
                  ),
                ],
              );
            }

            return Column(
              children: [
                content,
                const SizedBox(height: 24),
                image,
              ],
            );
          },
        ),
      ),
    );
  }

  // =============================================================
  // MINI INFO
  // =============================================================

  Widget _miniInfo(
      String strong,
      String small,
      ) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Container(
      width: 270,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.03)
            : Colors.black.withOpacity(0.025),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: neonBlue.withOpacity(0.14),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strong,
            style: TextStyle(
              color: primaryText,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            small,
            style: TextStyle(
              color: secondaryText,
              fontSize: 11,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // STATS
  // =============================================================

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        10,
        18,
        30,
      ),
      child: LayoutBuilder(
        builder: (
            context,
            constraints,
            ) {
          final List<Widget> cards = [
            const _StatCard(
              value: '10K+',
              label: 'CLIENTS EMPOWERED',
              color: neonBlue,
            ),
            const _StatCard(
              value: '95%',
              label: 'VISA SUCCESS RATE',
              color: neonPurple,
            ),
            const _StatCard(
              value: '24 Hrs',
              label: 'FAST-TRACK PROCESSING',
              color: neonBlue,
            ),
          ];

          if (constraints.maxWidth >= 760) {
            return Row(
              children: [
                Expanded(
                  child: cards[0],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: cards[1],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: cards[2],
                ),
              ],
            );
          }

          return Column(
            children: [
              cards[0],
              const SizedBox(height: 14),
              cards[1],
              const SizedBox(height: 14),
              cards[2],
            ],
          );
        },
      ),
    );
  }

  // =============================================================
  // MISSION
  // =============================================================

  Widget _buildMission() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        5,
        16,
        30,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.all(18),
        child: LayoutBuilder(
          builder: (
              context,
              constraints,
              ) {
            final bool wide = constraints.maxWidth >= 700;

            final Widget image = _networkImage(
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Visa-consultant-handing-scaled.jpg',
              height: wide ? 420 : 300,
              width: double.infinity,
              borderRadius: BorderRadius.circular(24),
            );

            final Widget content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionLabel(
                  'OUR MISSION AT SCHOLARSHIPHIVE EDUTANCY',
                ),

                const SizedBox(height: 10),

                Text(
                  'Turning barriers into bridges.',
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'At ScholarshipHive Edutancy, we exist to simplify '
                      'the complexities of immigration and education. Our '
                      'purpose goes beyond paperwork — we unite families, '
                      'empower students, and open doors to life-changing '
                      'opportunities. Every step we take is driven by your '
                      'dreams, ensuring your journey is as enriching as '
                      'the destination.',
                  style: TextStyle(
                    color: secondaryText,
                    fontSize: 15,
                    height: 1.65,
                  ),
                ),
              ],
            );

            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: image,
                  ),
                  const SizedBox(width: 26),
                  Expanded(
                    child: content,
                  ),
                ],
              );
            }

            return Column(
              children: [
                image,
                const SizedBox(height: 24),
                content,
              ],
            );
          },
        ),
      ),
    );
  }

  // =============================================================
  // VALUES
  // =============================================================

  Widget _buildValues() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        30,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('WHY WE DO IT'),

            const SizedBox(height: 10),

            Text(
              'The values that guide our study abroad consultancy.',
              style: TextStyle(
                color: primaryText,
                fontSize: 29,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'What shapes every application we file and every '
                  'student we support.',
              style: TextStyle(
                color: secondaryText,
                fontSize: 15,
                height: 1.55,
              ),
            ),

            const SizedBox(height: 22),

            LayoutBuilder(
              builder: (
                  context,
                  constraints,
                  ) {
                final int columns =
                constraints.maxWidth >= 900
                    ? 3
                    : constraints.maxWidth >= 560
                    ? 2
                    : 1;

                final double cardWidth =
                    (constraints.maxWidth -
                        ((columns - 1) * 12)) /
                        columns;

                final values = [
                  const _ValueData(
                    icon: '◎',
                    title: 'Accessible Global Education',
                    description:
                    'No one should be held back by bureaucratic '
                        'hurdles or lack of guidance.',
                    color: neonBlue,
                  ),
                  const _ValueData(
                    icon: '✓',
                    title: 'Committed to Student Success',
                    description:
                    'Your victory is ours — we celebrate every '
                        'visa approval and scholarship secured.',
                    color: neonPurple,
                  ),
                  const _ValueData(
                    icon: '↗',
                    title: 'Future-Focused',
                    description:
                    'We’re committed to creating brighter '
                        'tomorrows, one application at a time.',
                    color: neonBlue,
                  ),
                ];

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: values.map(
                        (value) {
                      return SizedBox(
                        width: cardWidth,
                        child: _ValueCard(
                          data: value,
                        ),
                      );
                    },
                  ).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // SUPPORT
  // =============================================================

  Widget _buildSupport() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        30,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('END-TO-END SUPPORT'),

            const SizedBox(height: 10),

            Text(
              'Complete Student Visa Assistance, from Application to Approval.',
              style: TextStyle(
                color: primaryText,
                fontSize: 27,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              'Our experienced consultants help students choose the '
                  'right study destinations, understand visa requirements, '
                  'and complete the application process smoothly — increasing '
                  'your chances of visa success.',
              style: TextStyle(
                color: secondaryText,
                fontSize: 15,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 22),

            _checkItem(
              'University admissions guidance',
            ),

            _checkItem(
              'Student visa application support',
            ),

            _checkItem(
              'Document preparation & SOP writing',
            ),

            _checkItem(
              'Scholarship guidance',
            ),

            _checkItem(
              'Interview preparation',
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // CHECK ITEM
  // =============================================================

  Widget _checkItem(String text) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 13,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 27,
            height: 27,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: neonBlue.withOpacity(0.10),
              border: Border.all(
                color: neonBlue.withOpacity(0.28),
              ),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: neonBlue,
              size: 16,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 3,
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: primaryText,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // SECTION LABEL
  // =============================================================

  Widget _sectionLabel(String text) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 2,
          decoration: BoxDecoration(
            color: neonBlue,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: neonBlue,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  // =============================================================
  // CONTACT
  // =============================================================

  Widget _buildContact() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        30,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel(
              'HAVE QUESTIONS ABOUT STUDYING ABROAD?',
            ),

            const SizedBox(height: 13),

            Text(
              'Contact ScholarshipHive Edutancy.',
              style: TextStyle(
                color: primaryText,
                fontSize: 29,
                fontWeight: FontWeight.w800,
                height: 1.1,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              'Trusted Study Abroad Consultants in Pakistan. Our '
                  'experienced consultants are ready to help you choose '
                  'the right university, scholarship, and visa pathway. '
                  'Contact us today to start your journey.',
              style: TextStyle(
                color: secondaryText,
                fontSize: 15,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 22),

            LayoutBuilder(
              builder: (
                  context,
                  constraints,
                  ) {
                final bool wide = constraints.maxWidth >= 650;

                final Widget callCard = _contactCard(
                  icon: Icons.phone_rounded,
                  title: 'Call us directly',
                  description:
                  'Speak to our consultants and start your journey '
                      'to international education today.',
                  child: GestureDetector(
                    onTap: _callAgent,
                    child: const Text(
                      '03111101421',
                      style: TextStyle(
                        color: neonBlue,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );

                final Widget whatsappCard = _contactCard(
                  icon: Icons.chat_rounded,
                  title: 'Contact us on WhatsApp',
                  description:
                  'Chat with our consultants and get guidance '
                      'about your study abroad journey.',
                  child: SizedBox(
                    height: 45,
                    child: OutlinedButton.icon(
                      onPressed: _openWhatsApp,
                      icon: const Icon(
                        Icons.chat_rounded,
                        size: 18,
                      ),
                      label: const Text(
                        'Open WhatsApp',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor:
                        isDark
                            ? Colors.white
                            : const Color(0xFF111827),
                        side: BorderSide(
                          color: neonPurple.withOpacity(0.65),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                );

                if (wide) {
                  return Row(
                    children: [
                      Expanded(
                        child: callCard,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: whatsappCard,
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    callCard,
                    const SizedBox(height: 14),
                    whatsappCard,
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // CONTACT CARD
  // =============================================================

  Widget _contactCard({
    required IconData icon,
    required String title,
    required String description,
    required Widget child,
  }) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.025)
            : Colors.black.withOpacity(0.025),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: neonBlue.withOpacity(0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: neonBlue.withOpacity(0.08),
              border: Border.all(
                color: neonBlue.withOpacity(0.18),
              ),
            ),
            child: Icon(
              icon,
              color: neonBlue,
              size: 20,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            title,
            style: TextStyle(
              color: primaryText,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            description,
            style: TextStyle(
              color: secondaryText,
              fontSize: 13,
              height: 1.55,
            ),
          ),

          const SizedBox(height: 15),

          child,
        ],
      ),
    );
  }

  // =============================================================
  // OFFICES / MAPS
  // =============================================================

  Widget _buildOffices() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        0,
        16,
        30,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel('OUR OFFICE LOCATIONS'),

            const SizedBox(height: 10),

            Text(
              'Find ScholarshipHive Edutancy.',
              style: TextStyle(
                color: primaryText,
                fontSize: 29,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Visit one of our offices for personalised guidance '
                  'about scholarships, university admissions and visas.',
              style: TextStyle(
                color: secondaryText,
                fontSize: 14,
                height: 1.55,
              ),
            ),

            const SizedBox(height: 22),

            _officeCard(
              title: 'Lahore Office',
              address:
              '4, Block R, 3 Khayaban-e-Firdousi, '
                  'Block R3, Phase 2 Johar Town, '
                  'Lahore, 54782, Pakistan',
              mapUrl:
              'https://www.google.com/maps/place/ScholarshipHive+Edutancy+%7C+Educational+Consultant+in+Lahore/@31.4504173,74.270691,17z/',
            ),

            const SizedBox(height: 14),

            _officeCard(
              title: 'Islamabad Office',
              address:
              'P3CF+4CM Islamabad, Pakistan',
              mapUrl:
              'https://www.google.com/maps/search/?api=1&query=P3CF%2B4CM%20Islamabad%2C%20Pakistan',
            ),

            const SizedBox(height: 14),

            _officeCard(
              title: 'Minchinabad Office',
              address:
              '5H68+WMC Minchinabad, Pakistan',
              mapUrl:
              'https://www.google.com/maps/search/?api=1&query=5H68%2BWMC%20Minchinabad%2C%20Pakistan',
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // OFFICE CARD
  // =============================================================

  Widget _officeCard({
    required String title,
    required String address,
    required String mapUrl,
  }) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.025)
            : Colors.black.withOpacity(0.025),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: neonBlue.withOpacity(0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: neonPurple.withOpacity(0.10),
                  border: Border.all(
                    color: neonPurple.withOpacity(0.20),
                  ),
                ),
                child: const Icon(
                  Icons.location_on_rounded,
                  color: neonPurple,
                  size: 20,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            address,
            style: TextStyle(
              color: secondaryText,
              fontSize: 13,
              height: 1.55,
            ),
          ),

          const SizedBox(height: 13),

          SizedBox(
            height: 42,
            child: OutlinedButton.icon(
              onPressed: () {
                _openMap(mapUrl);
              },
              icon: const Icon(
                Icons.map_rounded,
                size: 17,
              ),
              label: const Text(
                'Open in Maps',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor:
                isDark
                    ? Colors.white
                    : const Color(0xFF111827),
                side: BorderSide(
                  color: neonBlue.withOpacity(0.42),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // FOOTER
  // =============================================================

  Widget _buildFooter() {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark ? textWhite : const Color(0xFF111827);

    final Color secondaryText =
    isDark ? mutedText : const Color(0xFF4B5563);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        22,
        30,
        22,
        24,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF080D1C)
            : const Color(0xFFEFF3F8),
        border: Border(
          top: BorderSide(
            color: neonBlue.withOpacity(0.08),
          ),
        ),
      ),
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
            'Have questions about studying abroad? Contact '
                'ScholarshipHive Edutancy, trusted Study Abroad Consultants '
                'in Pakistan, today. Our experienced consultants are ready '
                'to help you choose the right university, scholarship, and '
                'visa pathway. Contact us today to start your journey.',
            style: TextStyle(
              color: secondaryText,
              fontSize: 13,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 18),

          GestureDetector(
            onTap: _callAgent,
            child: const Text(
              '03111101421',
              style: TextStyle(
                color: neonBlue,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _callAgent,
                  icon: const Icon(
                    Icons.phone_rounded,
                    size: 17,
                  ),
                  label: const Text(
                    'Call',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor:
                    isDark
                        ? Colors.white
                        : const Color(0xFF111827),
                    side: BorderSide(
                      color: neonBlue.withOpacity(0.38),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openWhatsApp,
                  icon: const Icon(
                    Icons.chat_rounded,
                    size: 17,
                  ),
                  label: const Text(
                    'WhatsApp',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor:
                    isDark
                        ? Colors.white
                        : const Color(0xFF111827),
                    side: BorderSide(
                      color: neonPurple.withOpacity(0.55),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            height: 1,
            color: isDark
                ? Colors.white10
                : Colors.black12,
          ),

          const SizedBox(height: 15),

          Text(
            '© 2026 ScholarshipHive Edutancy. All Rights Reserved.',
            style: TextStyle(
              color: isDark
                  ? Colors.white54
                  : const Color(0xFF6B7280),
              fontSize: 11,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            'Designed for Future Global Leaders.',
            style: TextStyle(
              color: isDark
                  ? Colors.white38
                  : const Color(0xFF9CA3AF),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // BUILD
  // =============================================================

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color backgroundColor =
    isDark
        ? darkBackground
        : const Color(0xFFF4F7FB);

    final Color primaryText =
    isDark
        ? textWhite
        : const Color(0xFF111827);

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,

        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(
                Icons.menu_rounded,
                color: primaryText,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),

        title: Text(
          'About Us',
          style: TextStyle(
            color: primaryText,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          // =====================================================
          // THEME TOGGLE
          // =====================================================

          IconButton(
            onPressed: ThemeController.toggleTheme,
            tooltip: isDark
                ? 'Switch to Light Mode'
                : 'Switch to Dark Mode',
            icon: Icon(
              isDark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: primaryText,
            ),
          ),

          IconButton(
            onPressed: _openWhatsApp,
            tooltip: 'WhatsApp',
            icon: const Icon(
              Icons.chat_rounded,
              color: neonBlue,
            ),
          ),

          IconButton(
            onPressed: _callAgent,
            tooltip: 'Call Agent',
            icon: const Icon(
              Icons.phone_rounded,
              color: neonPurple,
            ),
          ),
        ],
      ),

      drawer: const AppDrawer(
        currentPage: 'About Us',
      ),

      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _backgroundController,
              builder: (
                  context,
                  child,
                  ) {
                return CustomPaint(
                  painter: _NeonPainter(
                    _backgroundController.value,
                    isDark,
                  ),
                );
              },
            ),
          ),

          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    backgroundColor.withOpacity(
                      isDark ? 0.88 : 0.93,
                    ),
                    backgroundColor.withOpacity(
                      isDark ? 0.97 : 0.99,
                    ),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            top: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  _buildHero(),

                  _buildStats(),

                  _buildMission(),

                  _buildValues(),

                  _buildSupport(),

                  _buildContact(),

                  _buildOffices(),

                  _buildFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// STAT CARD
// =============================================================

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark
        ? textWhite
        : const Color(0xFF111827);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 145,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 24,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? cardBackground.withOpacity(0.92)
            : Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border(
          top: BorderSide(
            color: color,
            width: 3,
          ),
          left: BorderSide(
            color: color.withOpacity(0.16),
          ),
          right: BorderSide(
            color: color.withOpacity(0.16),
          ),
          bottom: BorderSide(
            color: color.withOpacity(0.16),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.10),
            blurRadius: 24,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 42,
              fontWeight: FontWeight.w800,
              height: 1,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            label,
            style: TextStyle(
              color: isDark
                  ? Colors.white70
                  : const Color(0xFF4B5563),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            isDark ? '' : '',
            style: TextStyle(
              color: primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// VALUE DATA
// =============================================================

class _ValueData {
  final String icon;
  final String title;
  final String description;
  final Color color;

  const _ValueData({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}

// =============================================================
// VALUE CARD
// =============================================================

class _ValueCard extends StatelessWidget {
  final _ValueData data;

  const _ValueCard({
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark =
        Theme.of(context).brightness == Brightness.dark;

    final Color primaryText =
    isDark
        ? textWhite
        : const Color(0xFF111827);

    final Color secondaryText =
    isDark
        ? mutedText
        : const Color(0xFF4B5563);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 220,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.025)
            : Colors.black.withOpacity(0.025),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: data.color.withOpacity(0.14),
        ),
        boxShadow: [
          BoxShadow(
            color: data.color.withOpacity(0.05),
            blurRadius: 24,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: data.color.withOpacity(0.08),
              border: Border.all(
                color: data.color.withOpacity(0.22),
              ),
            ),
            child: Text(
              data.icon,
              style: TextStyle(
                color: data.color,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            data.title,
            style: TextStyle(
              color: primaryText,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            data.description,
            style: TextStyle(
              color: secondaryText,
              fontSize: 14,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================
// NEON BACKGROUND
// =============================================================

class _NeonPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  _NeonPainter(
      this.progress,
      this.isDark,
      );

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final random = mathRandom(41);

    final Paint dotPaint = Paint()
      ..style = PaintingStyle.fill;

    final Paint linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6;

    // ---------------------------------------------------------
    // STARS / DOTS
    // ---------------------------------------------------------

    for (
    int i = 0;
    i < 90;
    i++
    ) {
      final double x =
          random.nextDouble() * size.width;

      final double baseY =
          random.nextDouble() * size.height;

      final double y =
          (baseY + progress * 25 + i * 1.5) %
              size.height;

      final double radius =
          random.nextDouble() * 1.4 + 0.25;

      dotPaint.color = i.isEven
          ? neonBlue.withOpacity(
        isDark ? 0.15 : 0.07,
      )
          : neonPurple.withOpacity(
        isDark ? 0.12 : 0.06,
      );

      canvas.drawCircle(
        Offset(x, y),
        radius,
        dotPaint,
      );
    }

    // ---------------------------------------------------------
    // GRID
    // ---------------------------------------------------------

    const double gridSpacing = 65;

    linePaint.color =
        neonBlue.withOpacity(
          isDark ? 0.018 : 0.025,
        );

    for (
    double x = 0;
    x <= size.width;
    x += gridSpacing
    ) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        linePaint,
      );
    }

    for (
    double y = 0;
    y <= size.height;
    y += gridSpacing
    ) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        linePaint,
      );
    }

    // ---------------------------------------------------------
    // MOVING LINES
    // ---------------------------------------------------------

    linePaint.color =
        neonPurple.withOpacity(
          isDark ? 0.018 : 0.022,
        );

    for (
    int i = 0;
    i < 8;
    i++
    ) {
      final double y =
          ((i * size.height / 8) +
              progress * size.height * 0.12) %
              size.height;

      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter oldDelegate,
      ) {
    return oldDelegate.progress != progress ||
        oldDelegate.isDark != isDark;
  }
}

// =============================================================
// RANDOM HELPER
// =============================================================

class _SimpleRandom {
  int seed;

  _SimpleRandom(
      this.seed,
      );

  double nextDouble() {
    seed =
    (seed * 1103515245 + 12345) &
    0x7fffffff;

    return seed / 0x7fffffff;
  }
}

_SimpleRandom mathRandom(
    int seed,
    ) {
  return _SimpleRandom(seed);
}