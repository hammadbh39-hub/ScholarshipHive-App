import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

// =============================================================
// FAQ SCREEN
// =============================================================

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final ScrollController _universityController =
  ScrollController();

  Timer? _universityTimer;

  int _openFaqIndex = 0;

  // ===========================================================
  // THEME COLORS
  // ===========================================================

  bool get isDark => ThemeController.isDark;

  Color get backgroundColor => isDark
      ? const Color(0xFF050816)
      : const Color(0xFFF7F9FC);

  Color get cardColor => isDark
      ? const Color(0xFF0D1326)
      : Colors.white;

  Color get primaryColor => isDark
      ? const Color(0xFF00E5FF)
      : const Color(0xFF0B72B9);

  Color get secondaryColor => isDark
      ? const Color(0xFF8B5CF6)
      : const Color(0xFF7C3AED);

  Color get primaryText => isDark
      ? const Color(0xFFF7FBFF)
      : const Color(0xFF111827);

  Color get mutedText => isDark
      ? const Color(0xFFB9C7DE)
      : const Color(0xFF4B5563);

  // ===========================================================
  // FAQ DATA
  // ===========================================================

  final List<_FaqItem> _faqs = const [
    _FaqItem(
      question: 'What services do you offer for studying abroad?',
      answer:
      'We provide end-to-end guidance across scholarships, internships, fellowships, study abroad placement, and academic conferences — helping you find the right opportunity and supporting you through every stage of the application.',
    ),
    _FaqItem(
      question:
      'What is the study abroad consultation process like?',
      answer:
      'We begin with a consultation to understand your goals, then recommend suitable opportunities and guide you through documentation, applications, and follow-up.',
    ),
    _FaqItem(
      question: 'How much do your study abroad services cost?',
      answer:
      'Our service fees depend on the program and level of support required. Contact us for detailed pricing based on your needs.',
    ),
    _FaqItem(
      question:
      'How do I get started with your consultancy services?',
      answer:
      'Simply contact our team, schedule a consultation, and we’ll guide you through every step of the application process.',
    ),
    _FaqItem(
      question: 'What is your success rate with placements?',
      answer:
      'We have successfully helped many students secure scholarships, admissions, internships, and study opportunities through our personalized guidance.',
    ),
  ];

  // ===========================================================
  // PARTNER UNIVERSITIES
  // ===========================================================

  final List<_UniversityLogo> _universities = const [
    _UniversityLogo(
      name: 'Harvard University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Harvard-University.png',
    ),
    _UniversityLogo(
      name: 'Massachusetts Institute of Technology',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    ),
    _UniversityLogo(
      name: 'University of Oxford',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Oxford.png',
    ),
    _UniversityLogo(
      name: 'University of Cambridge',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Cambridge-scaled.png',
    ),
    _UniversityLogo(
      name: 'Imperial College London',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Imperial-College-London-scaled.png',
    ),
    _UniversityLogo(
      name: 'Tsinghua University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Tsinghua-University.png',
    ),
    _UniversityLogo(
      name: 'Monash University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/monash-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'Peking University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/peking-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'Princeton University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/princeton-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'University of Edinburgh',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-edinburgh-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'Australian National University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/australian-national-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'University of Sydney',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-sydney-seeklogo.png',
    ),
  ];

  // ===========================================================
  // INIT
  // ===========================================================

  @override
  void initState() {
    super.initState();

    _universityTimer = Timer.periodic(
      const Duration(milliseconds: 35),
          (_) {
        if (!_universityController.hasClients ||
            !_universityController.position.hasContentDimensions) {
          return;
        }

        final max =
            _universityController.position.maxScrollExtent;

        if (max <= 0) {
          return;
        }

        final next =
            _universityController.offset + 0.7;

        if (next >= max) {
          _universityController.jumpTo(0);
        } else {
          _universityController.jumpTo(next);
        }
      },
    );
  }

  @override
  void dispose() {
    _universityTimer?.cancel();
    _universityController.dispose();
    super.dispose();
  }

  // ===========================================================
  // URL
  // ===========================================================

  Future<void> _launch(Uri uri) async {
    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  Future<void> _contactUs() async {
    await _launch(
      Uri.parse(
        'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
      ),
    );
  }

  Future<void> _openPhone() async {
    await _launch(
      Uri.parse('tel:+923111101421'),
    );
  }

  Future<void> _openMap(String url) async {
    await _launch(Uri.parse(url));
  }

  // ===========================================================
  // FAQ TOGGLE
  // ===========================================================

  void _toggleFaq(int index) {
    setState(() {
      if (_openFaqIndex == index) {
        _openFaqIndex = -1;
      } else {
        _openFaqIndex = index;
      }
    });
  }

  // ===========================================================
  // NETWORK IMAGE
  // ===========================================================

  Widget _networkImage(
      String url, {
        double? height,
        double? width,
        BoxFit fit = BoxFit.cover,
        BorderRadius? radius,
      }) {
    final borderRadius =
        radius ?? BorderRadius.circular(18);

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        height: height,
        width: width,
        fit: fit,
        errorBuilder: (
            context,
            error,
            stackTrace,
            ) {
          return Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(.04),
              borderRadius: borderRadius,
              border: Border.all(
                color: primaryColor.withOpacity(.18),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: primaryColor,
                size: 34,
              ),
            ),
          );
        },
        loadingBuilder: (
            context,
            child,
            progress,
            ) {
          if (progress == null) {
            return child;
          }

          return Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(.03),
              borderRadius: borderRadius,
            ),
            child: Center(
              child: CircularProgressIndicator(
                color: primaryColor,
                strokeWidth: 2,
              ),
            ),
          );
        },
      ),
    );
  }

  // ===========================================================
  // SECTION CARD
  // ===========================================================

  Widget _sectionCard({
    required Widget child,
    EdgeInsets padding =
    const EdgeInsets.all(20),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: isDark
            ? cardColor.withOpacity(.72)
            : cardColor,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: primaryColor.withOpacity(.14),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? primaryColor.withOpacity(.05)
                : Colors.black.withOpacity(.04),
            blurRadius: 28,
            spreadRadius: 1,
          ),
        ],
      ),
      child: child,
    );
  }

  // ===========================================================
  // SMALL HEADING
  // ===========================================================

  Widget _smallHeading(
      String text, {
        bool centered = false,
      }) {
    return Row(
      mainAxisSize:
      centered
          ? MainAxisSize.min
          : MainAxisSize.max,
      mainAxisAlignment:
      centered
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        Container(
          width: 30,
          height: 2,
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius:
            BorderRadius.circular(4),
            boxShadow: isDark
                ? [
              BoxShadow(
                color:
                primaryColor.withOpacity(.55),
                blurRadius: 8,
              ),
            ]
                : null,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: primaryColor,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.7,
          ),
        ),
      ],
    );
  }

  // ===========================================================
  // GRADIENT TITLE
  // ===========================================================

  Widget _gradientTitle(
      String text, {
        double fontSize = 32,
        TextAlign textAlign = TextAlign.left,
      }) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          LinearGradient(
            colors: [
              primaryColor,
              secondaryColor,
            ],
          ).createShader(bounds),
      child: Text(
        text,
        textAlign: textAlign,
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          height: 1.12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  // ===========================================================
  // HERO
  // ===========================================================

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        28,
        18,
        26,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.fromLTRB(
          20,
          28,
          20,
          30,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.center,
          children: [
            _smallHeading(
              'HERE TO HELP',
              centered: true,
            ),
            const SizedBox(height: 22),
            _gradientTitle(
              'Study Abroad Consultants Frequently Asked Questions',
              fontSize: 34,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            Text(
              'Get clear answers from our study abroad consultants about university admissions, scholarships, study visas, consultation costs, and how to start your study abroad journey.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: mutedText,
                fontSize: 15,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // FAQ SECTION
  // ===========================================================

  Widget _buildFaqSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        32,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide =
              constraints.maxWidth >= 900;

          final left = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _smallHeading(
                'QUESTIONS, ANSWERED',
              ),
              const SizedBox(height: 16),
              _gradientTitle(
                'Study Abroad Consultants\nQuestions & Answers',
                fontSize: 34,
              ),
              const SizedBox(height: 14),
              Text(
                'Everything you need to know before you start your application with ScholarshipHive Edutancy. Can’t find your answer? Reach out and we’ll walk you through it.',
                style: TextStyle(
                  color: mutedText,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color:
                      primaryColor.withOpacity(.08),
                      borderRadius:
                      BorderRadius.circular(10),
                      border: Border.all(
                        color:
                        primaryColor.withOpacity(.18),
                      ),
                    ),
                    child: Icon(
                      Icons.help_outline_rounded,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Open a question to read its answer.',
                      style: TextStyle(
                        color: mutedText,
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );

          final right = Container(
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(.025)
                  : Colors.white,
              borderRadius:
              BorderRadius.circular(22),
              border: Border.all(
                color:
                primaryColor.withOpacity(.12),
              ),
            ),
            child: Column(
              children: List.generate(
                _faqs.length,
                    (index) {
                  final faq = _faqs[index];
                  final open =
                      _openFaqIndex == index;

                  return _faqTile(
                    faq,
                    index,
                    open,
                  );
                },
              ),
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 8,
                  child: left,
                ),
                const SizedBox(width: 28),
                Expanded(
                  flex: 12,
                  child: right,
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _sectionCard(
                child: left,
              ),
              const SizedBox(height: 18),
              right,
            ],
          );
        },
      ),
    );
  }

  // ===========================================================
  // FAQ TILE
  // ===========================================================

  Widget _faqTile(
      _FaqItem faq,
      int index,
      bool open,
      ) {
    return InkWell(
      onTap: () => _toggleFaq(index),
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          18,
          19,
          14,
          19,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color:
              primaryColor.withOpacity(.10),
            ),
          ),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    faq.question,
                    style: TextStyle(
                      color: open
                          ? primaryColor
                          : primaryText,
                      fontSize: 15,
                      fontWeight:
                      FontWeight.w700,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedContainer(
                  duration:
                  const Duration(
                    milliseconds: 220,
                  ),
                  width: 34,
                  height: 34,
                  alignment:
                  Alignment.center,
                  decoration: BoxDecoration(
                    color: open
                        ? primaryColor
                        .withOpacity(.10)
                        : primaryText
                        .withOpacity(.025),
                    borderRadius:
                    BorderRadius.circular(10),
                    border: Border.all(
                      color: open
                          ? primaryColor
                          .withOpacity(.30)
                          : secondaryColor
                          .withOpacity(.18),
                    ),
                  ),
                  child: Text(
                    open ? '−' : '+',
                    style: TextStyle(
                      color: open
                          ? primaryColor
                          : secondaryColor,
                      fontSize: 21,
                      fontWeight:
                      FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
            AnimatedCrossFade(
              duration:
              const Duration(
                milliseconds: 220,
              ),
              crossFadeState: open
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild:
              const SizedBox.shrink(),
              secondChild: Padding(
                padding:
                const EdgeInsets.fromLTRB(
                  0,
                  14,
                  44,
                  2,
                ),
                child: Text(
                  faq.answer,
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 13,
                    height: 1.65,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // PARTNER UNIVERSITIES
  // ===========================================================

  Widget _buildPartnerUniversities() {
    final display = [
      ..._universities,
      ..._universities,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        30,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.fromLTRB(
          20,
          24,
          20,
          22,
        ),
        child: Column(
          children: [
            _smallHeading(
              'PARTNER UNIVERSITIES',
              centered: true,
            ),
            const SizedBox(height: 13),
            _gradientTitle(
              'Our Partner Universities',
              fontSize: 31,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'We collaborate with internationally recognized universities',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: mutedText,
                fontSize: 13,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius:
              BorderRadius.circular(18),
              child: Container(
                height: 92,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color:
                    primaryColor.withOpacity(.12),
                  ),
                ),
                child: ListView.separated(
                  controller:
                  _universityController,
                  scrollDirection:
                  Axis.horizontal,
                  physics:
                  const NeverScrollableScrollPhysics(),
                  itemCount: display.length,
                  separatorBuilder:
                      (_, index) {
                    return const SizedBox(
                      width: 50,
                    );
                  },
                  itemBuilder:
                      (context, index) {
                    final university =
                    display[index];

                    double imageHeight = 55;

                    if (university.name
                        .contains('Cambridge') ||
                        university.name
                            .contains('Imperial') ||
                        university.name
                            .contains('Sydney')) {
                      imageHeight = 62;
                    } else if (university.name
                        .contains('Massachusetts')) {
                      imageHeight = 48;
                    } else if (university.name
                        .contains('Oxford')) {
                      imageHeight = 58;
                    } else if (university.name
                        .contains('Harvard')) {
                      imageHeight = 54;
                    }

                    return Center(
                      child: _networkImage(
                        university.image,
                        width: 150,
                        height: imageHeight,
                        fit: BoxFit.contain,
                        radius:
                        BorderRadius.zero,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // CONTACT SECTION
  // ===========================================================

  Widget _buildContactSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child: _sectionCard(
        padding: const EdgeInsets.fromLTRB(
          20,
          25,
          20,
          25,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide =
                constraints.maxWidth >= 720;

            final content = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                _smallHeading(
                  'NEED MORE HELP?',
                ),
                const SizedBox(height: 11),
                _gradientTitle(
                  'Still Have Questions?',
                  fontSize: 32,
                ),
                const SizedBox(height: 12),
                Text(
                  'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 14,
                    height: 1.65,
                  ),
                ),
              ],
            );

            final button = ElevatedButton(
              onPressed: _contactUs,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                primaryColor,
                foregroundColor: isDark
                    ? backgroundColor
                    : Colors.white,
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 15,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(35),
                ),
              ),
              child: const Text(
                'CONTACT US  ↗',
                style: TextStyle(
                  fontWeight:
                  FontWeight.w800,
                  fontSize: 13,
                ),
              ),
            );

            if (wide) {
              return Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
                crossAxisAlignment:
                CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: content,
                  ),
                  const SizedBox(width: 24),
                  button,
                ],
              );
            }

            return Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                content,
                const SizedBox(height: 18),
                button,
              ],
            );
          },
        ),
      ),
    );
  }

  // ===========================================================
  // SOCIAL ICON
  // ===========================================================

  Widget _socialIcon({
    required String image,
    required String url,
    required String label,
  }) {
    return InkWell(
      onTap: () =>
          _launch(Uri.parse(url)),
      borderRadius:
      BorderRadius.circular(14),
      child: Tooltip(
        message: label,
        child: Container(
          width: 52,
          height: 52,
          padding:
          const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(14),
            border: Border.all(
              color:
              primaryColor.withOpacity(.18),
            ),
          ),
          child: _networkImage(
            image,
            fit: BoxFit.contain,
            radius:
            BorderRadius.circular(9),
          ),
        ),
      ),
    );
  }

  // ===========================================================
  // FOOTER
  // ===========================================================

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        18,
        34,
        18,
        25,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withOpacity(.22)
            : primaryColor.withOpacity(.04),
        border: Border(
          top: BorderSide(
            color:
            secondaryColor.withOpacity(.16),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                LinearGradient(
                  colors: [
                    primaryColor,
                    secondaryColor,
                  ],
                ).createShader(bounds),
            child: const Text(
              'ScholarshipHive\nEdutancy',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight:
                FontWeight.w800,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway. Contact us today to start your journey.',
            style: TextStyle(
              color: mutedText,
              fontSize: 13,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding:
            const EdgeInsets.fromLTRB(
              0,
              22,
              0,
              0,
            ),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: primaryText
                      .withOpacity(.08),
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: _openPhone,
                  child: Text(
                    '+92 3111101421',
                    style: TextStyle(
                      color: primaryText,
                      fontSize: 19,
                      fontWeight:
                      FontWeight.w500,
                      decoration:
                      TextDecoration.underline,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    _socialIcon(
                      image:
                      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                      url:
                      'https://www.instagram.com/scholarshiphiveedutancy/',
                      label: 'Instagram',
                    ),
                    _socialIcon(
                      image:
                      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                      url:
                      'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
                      label: 'WhatsApp',
                    ),
                    _socialIcon(
                      image:
                      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
                      url:
                      'https://www.facebook.com/AbdulWahabTBO/',
                      label: 'Facebook',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================
  // OFFICE MAPS
  // ===========================================================

  Widget _buildOfficeMaps() {
    const offices = [
      _OfficeItem(
        title:
        '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan',
        mapUrl:
        'https://www.google.com/maps/place/ScholarshipHive+Edutancy+%7C+Educational+Consultant+in+Lahore/@31.4504173,74.270691,17z/data=!3m1!4b1!4m6!3m5!1s0x8efdf7c0b6e4a4f3:0x17551d8618906fd8!8m2!3d31.4504173!4d74.270691!16s%2Fg%2F11y08g_g13?entry=ttu',
        query:
        '31.4504173,74.270691',
      ),
      _OfficeItem(
        title:
        '2- P3CF+4CM Islamabad, Pakistan',
        mapUrl:
        'https://www.google.com/maps/search/?api=1&query=P3CF%2B4CM%20Islamabad%2C%20Pakistan',
        query:
        'P3CF+4CM Islamabad, Pakistan',
      ),
      _OfficeItem(
        title:
        '3- 5H68+WMC Minchinabad, Pakistan',
        mapUrl:
        'https://www.google.com/maps/search/?api=1&query=5H68%2BWMC%20Minchinabad%2C%20Pakistan',
        query:
        '5H68+WMC Minchinabad, Pakistan',
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        18,
        26,
        18,
        0,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withOpacity(.18)
            : primaryColor.withOpacity(.025),
        border: Border(
          top: BorderSide(
            color:
            secondaryColor.withOpacity(.12),
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns =
          constraints.maxWidth >= 1000
              ? 3
              : constraints.maxWidth >= 650
              ? 2
              : 1;

          final width =
              (constraints.maxWidth -
                  ((columns - 1) * 18)) /
                  columns;

          return Wrap(
            spacing: 18,
            runSpacing: 24,
            children: offices
                .map(
                  (office) => SizedBox(
                width: width,
                child:
                _officeCard(office),
              ),
            )
                .toList(),
          );
        },
      ),
    );
  }

  Widget _officeCard(
      _OfficeItem office,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? cardColor.withOpacity(.75)
            : cardColor,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          primaryColor.withOpacity(.12),
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            office.title,
            maxLines: 3,
            overflow:
            TextOverflow.ellipsis,
            style: TextStyle(
              color: primaryText,
              fontSize: 13,
              fontWeight:
              FontWeight.w600,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: ClipRRect(
              borderRadius:
              BorderRadius.circular(15),
              child: Container(
                decoration: BoxDecoration(
                  gradient:
                  LinearGradient(
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
                    colors: isDark
                        ? [
                      primaryColor
                          .withOpacity(.10),
                      secondaryColor
                          .withOpacity(.12),
                      const Color(
                          0xFF071021),
                    ]
                        : [
                      primaryColor
                          .withOpacity(.06),
                      secondaryColor
                          .withOpacity(.06),
                      const Color(
                          0xFFF5F7FA),
                    ],
                  ),
                  border: Border.all(
                    color: primaryColor
                        .withOpacity(.16),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -25,
                      bottom: -30,
                      child: Icon(
                        Icons.map_rounded,
                        size: 150,
                        color: primaryColor
                            .withOpacity(.05),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .center,
                        children: [
                          Icon(
                            Icons
                                .location_on_rounded,
                            color:
                            primaryColor,
                            size: 38,
                          ),
                          const SizedBox(
                              height: 5),
                          Text(
                            'Google Maps',
                            style: TextStyle(
                              color:
                              primaryText,
                              fontWeight:
                              FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(
                              height: 3),
                          Text(
                            office.query,
                            textAlign:
                            TextAlign.center,
                            style: TextStyle(
                              color:
                              mutedText,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: ElevatedButton(
                        onPressed: () =>
                            _openMap(
                              office.mapUrl,
                            ),
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          Colors.white,
                          foregroundColor:
                          const Color(
                              0xFF0876D1),
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                6),
                          ),
                        ),
                        child: const Text(
                          'Maps ↗',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),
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

  // ===========================================================
  // BUILD
  // ===========================================================

  @override
  Widget build(BuildContext context) {
    final currentIsDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(
      backgroundColor: backgroundColor,

      drawer: const AppDrawer(
        currentPage: 'FAQ',
      ),

      appBar: AppBar(
        backgroundColor:
        backgroundColor,
        elevation: 0,
        surfaceTintColor:
        Colors.transparent,

        title: Text(
          'FAQ',
          style: TextStyle(
            color: primaryText,
            fontWeight:
            FontWeight.w800,
          ),
        ),

        actions: [
          // =====================================================
          // THEME TOGGLE
          // =====================================================

          IconButton(
            onPressed:
            ThemeController.toggleTheme,
            tooltip: currentIsDark
                ? 'Switch to Light Mode'
                : 'Switch to Dark Mode',
            icon: Icon(
              currentIsDark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: primaryColor,
            ),
          ),

          // =====================================================
          // CALL
          // =====================================================

          IconButton(
            onPressed: _openPhone,
            tooltip: 'Call Agent',
            icon: Icon(
              Icons.call_rounded,
              color: primaryColor,
            ),
          ),

          // =====================================================
          // CONTACT
          // =====================================================

          IconButton(
            onPressed: _contactUs,
            tooltip: 'Contact Us',
            icon: Icon(
              Icons.chat_rounded,
              color: secondaryColor,
            ),
          ),
        ],
      ),

      body: _NeonBackground(
        isDark: currentIsDark,
        backgroundColor: backgroundColor,
        primaryColor: primaryColor,
        secondaryColor: secondaryColor,
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            physics:
            const BouncingScrollPhysics(),
            child: Column(
              children: [
                _buildHero(),
                _buildFaqSection(),
                _buildPartnerUniversities(),
                _buildContactSection(),
                _buildFooter(),
                _buildOfficeMaps(),

                Container(
                  width: double.infinity,
                  color: isDark
                      ? Colors.black
                      .withOpacity(.18)
                      : primaryColor
                      .withOpacity(.025),
                  padding:
                  const EdgeInsets.fromLTRB(
                    18,
                    22,
                    18,
                    36,
                  ),
                  child: Text(
                    '© 2026 ScholarshipHive Edutancy. All Rights Reserved.\nDesigned for Future Global Leaders.',
                    textAlign:
                    TextAlign.center,
                    style: TextStyle(
                      color: primaryText,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================
// FAQ MODEL
// =============================================================

class _FaqItem {
  final String question;
  final String answer;

  const _FaqItem({
    required this.question,
    required this.answer,
  });
}

// =============================================================
// UNIVERSITY MODEL
// =============================================================

class _UniversityLogo {
  final String name;
  final String image;

  const _UniversityLogo({
    required this.name,
    required this.image,
  });
}

// =============================================================
// OFFICE MODEL
// =============================================================

class _OfficeItem {
  final String title;
  final String mapUrl;
  final String query;

  const _OfficeItem({
    required this.title,
    required this.mapUrl,
    required this.query,
  });
}

// =============================================================
// THEME-AWARE BACKGROUND
// =============================================================

class _NeonBackground extends StatefulWidget {
  final Widget child;
  final bool isDark;
  final Color backgroundColor;
  final Color primaryColor;
  final Color secondaryColor;

  const _NeonBackground({
    required this.child,
    required this.isDark,
    required this.backgroundColor,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  State<_NeonBackground> createState() =>
      _NeonBackgroundState();
}

class _NeonBackgroundState
    extends State<_NeonBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller =
    AnimationController(
      vsync: this,
      duration:
      const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // =========================================================
    // DARK MODE
    // =========================================================

    if (widget.isDark) {
      return Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _controller,
              builder:
                  (context, child) {
                return CustomPaint(
                  painter: _NeonPainter(
                    _controller.value,
                    widget.primaryColor,
                    widget.secondaryColor,
                  ),
                );
              },
            ),
          ),

          Positioned.fill(
            child: Container(
              decoration:
              BoxDecoration(
                gradient:
                LinearGradient(
                  begin:
                  Alignment.topCenter,
                  end:
                  Alignment.bottomCenter,
                  colors: [
                    widget.backgroundColor
                        .withOpacity(.84),
                    widget.backgroundColor
                        .withOpacity(.97),
                  ],
                ),
              ),
            ),
          ),

          widget.child,
        ],
      );
    }

    // =========================================================
    // LIGHT MODE
    // =========================================================

    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration:
            const BoxDecoration(
              gradient: LinearGradient(
                begin:
                Alignment.topCenter,
                end:
                Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFF7F9FC),
                ],
              ),
            ),
          ),
        ),

        Positioned(
          top: -120,
          left: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration:
            BoxDecoration(
              shape:
              BoxShape.circle,
              color: widget.primaryColor
                  .withOpacity(.035),
            ),
          ),
        ),

        Positioned(
          bottom: -150,
          right: -100,
          child: Container(
            width: 340,
            height: 340,
            decoration:
            BoxDecoration(
              shape:
              BoxShape.circle,
              color: widget.secondaryColor
                  .withOpacity(.035),
            ),
          ),
        ),

        widget.child,
      ],
    );
  }
}

// =============================================================
// NEON PAINTER
// =============================================================

class _NeonPainter
    extends CustomPainter {
  final double progress;
  final Color primaryColor;
  final Color secondaryColor;

  _NeonPainter(
      this.progress,
      this.primaryColor,
      this.secondaryColor,
      );

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final random =
    math.Random(73);

    final dotPaint =
    Paint()
      ..style =
          PaintingStyle.fill;

    final linePaint =
    Paint()
      ..style =
          PaintingStyle.stroke
      ..strokeWidth = .6;

    // =========================================================
    // DOTS
    // =========================================================

    for (int i = 0; i < 95; i++) {
      final x =
          random.nextDouble() *
              size.width;

      final baseY =
          random.nextDouble() *
              size.height;

      final y =
          (baseY +
              progress * 28 +
              i * 1.7) %
              size.height;

      final radius =
          random.nextDouble() *
              1.5 +
              .25;

      dotPaint.color = i.isEven
          ? primaryColor
          .withOpacity(.18)
          : secondaryColor
          .withOpacity(.14);

      canvas.drawCircle(
        Offset(x, y),
        radius,
        dotPaint,
      );
    }

    // =========================================================
    // GRID
    // =========================================================

    const gridSpacing = 55.0;

    linePaint.color =
        primaryColor
            .withOpacity(.025);

    for (
    double x = 0;
    x < size.width;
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
    y < size.height;
    y += gridSpacing
    ) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        linePaint,
      );
    }

    // =========================================================
    // CYAN GLOW
    // =========================================================

    final glowPaint =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          primaryColor
              .withOpacity(.10),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .18,
            size.height * .13,
          ),
          radius: 220,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .18,
        size.height * .13,
      ),
      220,
      glowPaint,
    );

    // =========================================================
    // PURPLE GLOW
    // =========================================================

    final glowPaint2 =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          secondaryColor
              .withOpacity(.08),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .87,
            size.height * .73,
          ),
          radius: 250,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .87,
        size.height * .73,
      ),
      250,
      glowPaint2,
    );
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress ||
        oldDelegate.primaryColor !=
            primaryColor ||
        oldDelegate.secondaryColor !=
            secondaryColor;
  }
}