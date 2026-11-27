import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInCanadaScreen extends StatefulWidget {
  const StudyInCanadaScreen({super.key});

  @override
  State<StudyInCanadaScreen> createState() =>
      _StudyInCanadaScreenState();
}

class _StudyInCanadaScreenState extends State<StudyInCanadaScreen> {
  static const darkBackground = Color(0xFF050816);
  static const cardBackground = Color(0xFF0D1326);
  static const neonBlue = Color(0xFF00E5FF);
  static const neonPurple = Color(0xFF8B5CF6);
  static const textWhite = Color(0xFFF7FBFF);
  static const mutedText = Color(0xFFB9C7DE);

  bool get _isDark => ThemeController.isDark;

  Color get _pageBackground =>
      _isDark ? darkBackground : const Color(0xFFF4F9FF);

  Color get _cardColor =>
      _isDark ? cardBackground : Colors.white;

  Color get _primaryText =>
      _isDark ? textWhite : const Color(0xFF12335A);

  Color get _secondaryText =>
      _isDark ? mutedText : const Color(0xFF4F6480);

  Color get _softSurface =>
      _isDark ? Colors.white.withOpacity(.025) : const Color(0xFFF7FBFF);

  Color get _borderColor =>
      _isDark ? Colors.white.withOpacity(.08) : const Color(0xFFD9EAF7);

  final ScrollController _universityController = ScrollController();
  Timer? _universityTimer;

  final List<_AdvantageItem> _advantages = const [
    _AdvantageItem(
      icon: Icons.groups_rounded,
      title: 'Experienced Team',
      description:
      'Experienced guidance for students planning admission, scholarships and study permit applications for Canada.',
    ),
    _AdvantageItem(
      icon: Icons.track_changes_rounded,
      title: 'Personalized Approach',
      description:
      'A study plan tailored around your academic background, preferred program, budget and future goals.',
    ),
    _AdvantageItem(
      icon: Icons.verified_rounded,
      title: 'Application Support',
      description:
      'Support with university selection, application preparation, document review and the next steps of your journey.',
    ),
    _AdvantageItem(
      icon: Icons.handshake_rounded,
      title: 'Complete Guidance',
      description:
      'Guidance from the initial consultation through admission and preparation for your Canadian study permit application.',
    ),
  ];

  final List<_ProcessSection> _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow: 'SCHOLARSHIPS & FUNDING',
      title: 'Scholarships & Funding Opportunities',
      description:
      'Explore university scholarships, entrance awards and other funding opportunities available to eligible international students.',
      items: [
        _ProcessItem(
          icon: Icons.card_giftcard_rounded,
          title: 'Scholarship Opportunities',
          description:
          'Canadian universities and institutions may offer entrance scholarships, merit-based awards and program-specific funding for international students.',
        ),
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Choose the Right Program',
          description:
          'Your academic profile, previous qualification, English-language ability and career goals help determine suitable programs and institutions.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: 'Budget Planning',
          description:
          'Plan tuition, accommodation, living expenses, insurance, travel and other study-related costs before submitting your application.',
        ),
      ],
    ),
    _ProcessSection(
      number: '2',
      eyebrow: 'CANADA APPLICATION PROCEDURE',
      title: 'From Application to Study Permit',
      description:
      'A clear step-by-step pathway from choosing your Canadian program to preparing your study permit application.',
      items: [
        _ProcessItem(
          icon: Icons.search_rounded,
          step: 'STAGE 01',
          title: 'Program & University Selection',
          description:
          'Choose a suitable Canadian university or college and select a program that matches your academic background and future plans.',
        ),
        _ProcessItem(
          icon: Icons.upload_file_rounded,
          step: 'STAGE 02',
          title: 'Document Submission',
          description:
          'Prepare and submit your academic, identification and supporting documents according to the institution requirements.',
        ),
        _ProcessItem(
          icon: Icons.mark_email_read_rounded,
          step: 'STAGE 03',
          title: 'Admission Decision',
          description:
          'After the institution reviews your application, follow the required steps to accept your offer and complete admission formalities.',
        ),
        _ProcessItem(
          icon: Icons.receipt_long_rounded,
          step: 'STAGE 04',
          title: 'Financial & Supporting Documents',
          description:
          'Prepare the financial and supporting documentation required for your study permit application based on the current rules.',
        ),
        _ProcessItem(
          icon: Icons.description_rounded,
          step: 'STAGE 05',
          title: 'Study Permit Application',
          description:
          'Prepare and submit your Canadian study permit application with the required forms, documents and supporting evidence.',
        ),
        _ProcessItem(
          icon: Icons.flight_takeoff_rounded,
          step: 'STAGE 06',
          title: 'Prepare for Canada',
          description:
          'After your application process is completed, prepare your travel, accommodation and arrival plans for studying in Canada.',
        ),
      ],
    ),
    _ProcessSection(
      number: '3',
      eyebrow: 'POPULAR PROGRAMS',
      title: 'Popular Programs in Canada',
      description:
      'Canada offers a wide range of programs for international students across business, technology, healthcare, engineering and other fields.',
      items: [
        _ProcessItem(
          icon: Icons.computer_rounded,
          title: 'Computer Science & IT',
          description:
          'Programs in computer science, software development, data, cybersecurity, artificial intelligence and information technology.',
        ),
        _ProcessItem(
          icon: Icons.business_center_rounded,
          title: 'Business & Management',
          description:
          'Business administration, finance, marketing, accounting, management and related programs are available across Canadian institutions.',
        ),
        _ProcessItem(
          icon: Icons.engineering_rounded,
          title: 'Engineering & Technology',
          description:
          'Explore engineering and technology programs across areas such as civil, mechanical, electrical, software and related disciplines.',
        ),
        _ProcessItem(
          icon: Icons.medical_services_rounded,
          title: 'Health & Life Sciences',
          description:
          'Canadian institutions offer a range of programs related to health sciences, biotechnology, life sciences and healthcare fields.',
        ),
      ],
    ),
    _ProcessSection(
      number: '4',
      eyebrow: 'STUDENT LIFE',
      title: 'Student Life in Canada',
      description:
      'Experience a multicultural environment, modern campuses and a wide range of accommodation and lifestyle options.',
      items: [
        _ProcessItem(
          icon: Icons.apartment_rounded,
          title: 'Accommodation',
          description:
          'Students can explore university residences, private rooms, shared accommodation and other housing options depending on the city and institution.',
        ),
        _ProcessItem(
          icon: Icons.restaurant_rounded,
          title: 'Food & Community',
          description:
          'Canadian cities are multicultural and offer a wide variety of international, South Asian, Pakistani and halal food options.',
        ),
        _ProcessItem(
          icon: Icons.directions_bus_rounded,
          title: 'Transport & Daily Life',
          description:
          'Major Canadian cities provide public transportation and a range of services that make day-to-day student life more convenient.',
        ),
        _ProcessItem(
          icon: Icons.language_rounded,
          title: 'Multicultural Environment',
          description:
          'Students study alongside people from many countries and can experience a diverse academic and social environment.',
        ),
      ],
    ),
    _ProcessSection(
      number: '5',
      eyebrow: 'REQUIRED DOCUMENTS',
      title: 'Required Documents',
      description:
      'The exact requirements vary by institution and application type, so documents should always be checked before submission.',
      items: [
        _ProcessItem(
          icon: Icons.description_rounded,
          title: 'For Admission',
          description:
          'Valid passport\n'
              'Academic certificates and transcripts\n'
              'English-language test result where required\n'
              'Passport-size photographs where required\n'
              'Statement of purpose / study plan where required\n'
              'CV or resume where required\n'
              'Recommendation letters where required\n'
              'Program-specific documents',
        ),
        _ProcessItem(
          icon: Icons.assignment_rounded,
          title: 'For Study Permit',
          description:
          'Valid passport\n'
              'Letter of acceptance from the institution\n'
              'Required provincial/territorial attestation or supporting document where applicable\n'
              'Proof of financial support\n'
              'Study plan / letter of explanation where required\n'
              'Biometrics and medical examination where applicable\n'
              'Additional documents requested by the immigration authorities',
        ),
      ],
    ),
  ];

  final List<_UniversityLogo> _universities = const [
    _UniversityLogo(
      name: 'University of Toronto',
      image:
      'https://images.unsplash.com/photo-1517935706615-2717063c2225?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'University of British Columbia',
      image:
      'https://images.unsplash.com/photo-1503614472-8c93d56e92ce?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'McGill University',
      image:
      'https://images.unsplash.com/photo-1519671282427-6f5b8a9b8d8a?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'University of Alberta',
      image:
      'https://images.unsplash.com/photo-1511497584788-876760111969?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'University of Waterloo',
      image:
      'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'Western University',
      image:
      'https://images.unsplash.com/photo-1564981797816-1043664bf78d?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'McMaster University',
      image:
      'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=600&q=80',
    ),
    _UniversityLogo(
      name: 'University of Calgary',
      image:
      'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=600&q=80',
    ),
  ];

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

        if (max <= 0) return;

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

  Future<void> _callAgent() async {
    await _launch(
      Uri.parse('tel:+923111101421'),
    );
  }

  Future<void> _openMap(String address) async {
    final encoded = Uri.encodeComponent(address);

    await _launch(
      Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$encoded',
      ),
    );
  }

  Widget _networkImage(
      String url, {
        double? height,
        BoxFit fit = BoxFit.cover,
        BorderRadius? radius,
      }) {
    final borderRadius =
        radius ?? BorderRadius.circular(20);

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        width: double.infinity,
        height: height,
        fit: fit,
        errorBuilder: (
            context,
            error,
            stackTrace,
            ) {
          return Container(
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              color: _cardColor,
              border: Border.all(
                color: neonBlue.withOpacity(.25),
              ),
            ),
            child: const Icon(
              Icons.image_not_supported_outlined,
              color: neonBlue,
              size: 44,
            ),
          );
        },
        loadingBuilder: (
            context,
            child,
            progress,
            ) {
          if (progress == null) return child;

          return Container(
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: borderRadius,
            ),
            child: const Center(
              child: CircularProgressIndicator(
                color: neonBlue,
                strokeWidth: 2,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _sectionHeader({
    required String eyebrow,
    required String title,
    String? description,
  }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 2,
              margin:
              const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: neonBlue,
                borderRadius:
                BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color:
                    neonBlue.withOpacity(.65),
                    blurRadius: 9,
                  ),
                ],
              ),
            ),
            Flexible(
              child: Text(
                eyebrow,
                style: const TextStyle(
                  color: neonBlue,
                  fontSize: 11,
                  fontWeight:
                  FontWeight.w800,
                  letterSpacing: 1.7,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        ShaderMask(
          shaderCallback: (bounds) =>
              const LinearGradient(
                colors: [
                  neonBlue,
                  neonPurple,
                ],
              ).createShader(bounds),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              height: 1.12,
              fontWeight:
              FontWeight.w800,
            ),
          ),
        ),
        if (description != null) ...[
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 15,
              height: 1.65,
            ),
          ),
        ],
      ],
    );
  }

  Widget _sectionCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _isDark
            ? cardBackground.withOpacity(.42)
            : Colors.white,
        borderRadius:
        BorderRadius.circular(28),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: child,
    );
  }

  Widget _buildHero() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        32,
      ),
      child: LayoutBuilder(
        builder:
            (context, constraints) {
          final wide =
              constraints.maxWidth >= 820;

          final content = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 2,
                    decoration:
                    BoxDecoration(
                      color: neonBlue,
                      borderRadius:
                      BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'STUDY IN CANADA',
                    style: TextStyle(
                      color: neonBlue,
                      fontSize: 11,
                      fontWeight:
                      FontWeight.w800,
                      letterSpacing: 1.8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ShaderMask(
                shaderCallback:
                    (bounds) =>
                    const LinearGradient(
                      colors: [
                        neonBlue,
                        neonPurple,
                      ],
                    ).createShader(bounds),
                child: const Text(
                  'From\nadmission\nto Canada',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    height: .98,
                    letterSpacing: -1.5,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Explore study opportunities in Canada with guidance for university selection, scholarships, admission applications and study permit preparation.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child:
                    ElevatedButton.icon(
                      onPressed:
                      _contactUs,
                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        neonBlue,
                        foregroundColor:
                        darkBackground,
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                            30,
                          ),
                        ),
                      ),
                      icon: const Icon(
                        Icons.chat_rounded,
                        size: 18,
                      ),
                      label: const Text(
                        'Contact Us ↗',
                        style: TextStyle(
                          fontWeight:
                          FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed:
                    _callAgent,
                    style:
                    IconButton.styleFrom(
                      backgroundColor:
                      neonPurple
                          .withOpacity(.16),
                      side: BorderSide(
                        color:
                        neonPurple
                            .withOpacity(.45),
                      ),
                    ),
                    icon: const Icon(
                      Icons.call_rounded,
                      color: textWhite,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _miniInfo(
                    'Canada study pathways',
                    'Programs, admission & study permit guidance',
                  ),
                  _miniInfo(
                    'Lahore · Islamabad · Minchinabad',
                    'Three office locations',
                  ),
                ],
              ),
            ],
          );

          final image = Container(
            height: wide ? 480 : 300,
            decoration:
            BoxDecoration(
              borderRadius:
              BorderRadius.circular(26),
              border: Border.all(
                color:
                neonBlue.withOpacity(.35),
              ),
              boxShadow: [
                BoxShadow(
                  color:
                  neonBlue.withOpacity(.16),
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color:
                  neonPurple.withOpacity(.12),
                  blurRadius: 50,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: _networkImage(
              'https://images.unsplash.com/photo-1503614472-8c93d56e92ce?auto=format&fit=crop&w=1200&q=85',
              radius:
              BorderRadius.circular(26),
              fit: BoxFit.cover,
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(child: content),
                const SizedBox(width: 28),
                Expanded(child: image),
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
    );
  }

  Widget _miniInfo(
      String strong,
      String small,
      ) {
    return Container(
      width: 270,
      padding:
      const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: _isDark
            ? Colors.white.withOpacity(.03)
            : const Color(0xFFEAF4FF),
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color:
          neonBlue.withOpacity(.14),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            strong,
            style: TextStyle(
              color: _primaryText,
              fontWeight:
              FontWeight.w700,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            small,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvantages() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        8,
        18,
        34,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              eyebrow: 'WHY CHOOSE US',
              title:
              'Your Canada study journey, guided',
              description:
              'Get practical guidance at every stage, from choosing a program to preparing for your Canadian study permit application.',
            ),
            const SizedBox(height: 22),
            LayoutBuilder(
              builder:
                  (context, constraints) {
                final columns =
                constraints.maxWidth >= 900
                    ? 4
                    : constraints.maxWidth >= 560
                    ? 2
                    : 1;

                final width =
                    (constraints.maxWidth -
                        ((columns - 1) * 12)) /
                        columns;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: _advantages
                      .map(
                        (item) => SizedBox(
                      width: width,
                      child:
                      _advantageCard(item),
                    ),
                  )
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _advantageCard(
      _AdvantageItem item,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(18),
      decoration:
      BoxDecoration(
        gradient:
        LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _cardColor,
            _isDark
                ? neonPurple.withOpacity(.05)
                : const Color(0xFFF8FBFF),
          ],
        ),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color: _isDark
              ? neonBlue.withOpacity(.16)
              : const Color(0xFFD9EAF7),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration:
            BoxDecoration(
              color:
              neonBlue.withOpacity(.08),
              borderRadius:
              BorderRadius.circular(14),
              border: Border.all(
                color:
                neonBlue.withOpacity(.2),
              ),
            ),
            child: Icon(
              item.icon,
              color: neonBlue,
              size: 24,
            ),
          ),
          const SizedBox(height: 17),
          Text(
            item.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 17,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessSection(
      _ProcessSection section,
      int index,
      ) {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment:
                  Alignment.center,
                  decoration:
                  BoxDecoration(
                    shape: BoxShape.circle,
                    gradient:
                    const LinearGradient(
                      colors: [
                        neonBlue,
                        neonPurple,
                      ],
                    ),
                  ),
                  child: Text(
                    section.number,
                    style:
                    const TextStyle(
                      color: darkBackground,
                      fontWeight:
                      FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _sectionHeader(
                    eyebrow:
                    section.eyebrow,
                    title: section.title,
                    description:
                    section.description,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...List.generate(
              section.items.length,
                  (itemIndex) => Padding(
                padding: EdgeInsets.only(
                  bottom: itemIndex ==
                      section.items.length - 1
                      ? 0
                      : 12,
                ),
                child: _processCard(
                  section.items[itemIndex],
                  accentIndex:
                  index + itemIndex,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _processCard(
      _ProcessItem item, {
        required int accentIndex,
      }) {
    final accent =
    accentIndex.isEven
        ? neonBlue
        : neonPurple;

    return Container(
      padding:
      const EdgeInsets.all(17),
      decoration:
      BoxDecoration(
        color: _softSurface,
        borderRadius:
        BorderRadius.circular(18),
        border: Border.all(
          color:
          accent.withOpacity(.17),
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration:
            BoxDecoration(
              color:
              accent.withOpacity(.08),
              borderRadius:
              BorderRadius.circular(12),
              border: Border.all(
                color:
                accent.withOpacity(.22),
              ),
            ),
            child: Icon(
              item.icon,
              color: accent,
              size: 21,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                if (item.step != null) ...[
                  Text(
                    item.step!,
                    style: TextStyle(
                      color: accent,
                      fontSize: 10,
                      fontWeight:
                      FontWeight.w800,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                Text(
                  item.title,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 15,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.description,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 13,
                    height: 1.65,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUniversities() {
    final displayUniversities = [
      ..._universities,
      ..._universities,
    ];

    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              eyebrow:
              'CANADIAN UNIVERSITIES',
              title:
              'Explore Canadian Universities',
              description:
              'Explore institutions and programs across different provinces and cities in Canada.',
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 128,
              child:
              ListView.separated(
                controller:
                _universityController,
                scrollDirection:
                Axis.horizontal,
                physics:
                const NeverScrollableScrollPhysics(),
                itemCount:
                displayUniversities.length,
                separatorBuilder:
                    (_, __) =>
                const SizedBox(width: 14),
                itemBuilder:
                    (context, index) {
                  final university =
                  displayUniversities[index];

                  return Container(
                    width: 160,
                    padding:
                    const EdgeInsets.all(14),
                    decoration:
                    BoxDecoration(
                      color: Colors.white
                          .withOpacity(.96),
                      borderRadius:
                      BorderRadius.circular(18),
                      border:
                      Border.all(
                        color:
                        neonBlue.withOpacity(.18),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child:
                          _networkImage(
                            university.image,
                            fit: BoxFit.cover,
                            radius:
                            BorderRadius.circular(10),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          university.name,
                          textAlign:
                          TextAlign.center,
                          maxLines: 2,
                          overflow:
                          TextOverflow.ellipsis,
                          style:
                          const TextStyle(
                            color:
                            Color(0xFF12335A),
                            fontSize: 10.5,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContact() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              eyebrow: 'GET IN TOUCH',
              title:
              'Have questions about studying in Canada?',
              description:
              'Contact ScholarshipHive Edutancy for guidance on Canadian universities, programs, scholarships, admission and study permit preparation.',
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: _contactUs,
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                neonPurple,
                foregroundColor:
                Colors.white,
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(30),
                ),
              ),
              icon: const Icon(
                Icons.chat_bubble_rounded,
                size: 18,
              ),
              label: const Text(
                'Contact ScholarshipHive Edutancy',
                style: TextStyle(
                  fontWeight:
                  FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              children: [
                _socialButton(
                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                  label: 'Instagram',
                  url:
                  'https://www.instagram.com/scholarshiphiveedutancy/',
                ),
                _socialButton(
                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                  label: 'WhatsApp',
                  url:
                  'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
                ),
                _socialButton(
                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
                  label: 'Facebook',
                  url:
                  'https://www.facebook.com/AbdulWahabTBO/',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialButton({
    required String image,
    required String label,
    required String url,
  }) {
    return InkWell(
      onTap: () =>
          _launch(Uri.parse(url)),
      borderRadius:
      BorderRadius.circular(15),
      child: Tooltip(
        message: label,
        child: Container(
          width: 52,
          height: 52,
          padding:
          const EdgeInsets.all(6),
          decoration:
          BoxDecoration(
            color:
            Colors.white.withOpacity(.96),
            borderRadius:
            BorderRadius.circular(15),
            border: Border.all(
              color:
              neonBlue.withOpacity(.2),
            ),
          ),
          child: _networkImage(
            image,
            fit: BoxFit.contain,
            radius:
            BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  Widget _buildOfficeMaps() {
    const offices = [
      '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan',
      '2- P3CF+4CM Islamabad, Pakistan',
      '3- 5H68+WMC Minchinabad, Pakistan',
    ];

    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              eyebrow: 'OUR OFFICES',
              title:
              'Lahore · Islamabad · Minchinabad',
              description:
              'Visit or contact our offices for personalized study abroad guidance.',
            ),
            const SizedBox(height: 18),
            ...offices.map(
                  (address) => Padding(
                padding:
                const EdgeInsets.only(
                  bottom: 12,
                ),
                child: Container(
                  padding:
                  const EdgeInsets.all(15),
                  decoration:
                  BoxDecoration(
                    color: _softSurface,
                    borderRadius:
                    BorderRadius.circular(16),
                    border:
                    Border.all(
                      color: _borderColor,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: neonBlue,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          address,
                          style:
                          TextStyle(
                            color:
                            _secondaryText,
                            fontSize: 13,
                            height: 1.55,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () =>
                            _openMap(address),
                        style:
                        OutlinedButton.styleFrom(
                          foregroundColor:
                          neonBlue,
                          side:
                          BorderSide(
                            color:
                            neonBlue.withOpacity(.4),
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(20),
                          ),
                        ),
                        child:
                        const Text('Maps ↗'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.fromLTRB(
        18,
        32,
        18,
        34,
      ),
      decoration:
      BoxDecoration(
        color: _isDark
            ? const Color(0xFF030611)
            : const Color(0xFFEAF2FA),
        border: Border(
          top: BorderSide(
            color:
            neonPurple.withOpacity(.16),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback:
                (bounds) =>
                const LinearGradient(
                  colors: [
                    neonBlue,
                    neonPurple,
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
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy for guidance on Canadian universities, programs, scholarships, admission and study permit preparation.',
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(
      BuildContext context,
      ) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable:
      ThemeController.themeMode,
      builder:
          (context, themeMode, child) {
        final bool isDark =
            themeMode == ThemeMode.dark;

        final Color currentBackground =
        isDark
            ? darkBackground
            : const Color(0xFFF4F9FF);

        final Color currentAppBar =
        isDark
            ? darkBackground
            : const Color(0xFFF4F9FF);

        final Color currentTitleColor =
        isDark
            ? textWhite
            : const Color(0xFF12335A);

        final Color currentFabForeground =
        isDark
            ? darkBackground
            : Colors.white;

        return Scaffold(
          backgroundColor:
          currentBackground,
          drawer: const AppDrawer(
            currentPage:
            'Study in Canada',
          ),
          appBar: AppBar(
            backgroundColor:
            currentAppBar,
            elevation: 0,
            title: Text(
              'Study in Canada',
              style: TextStyle(
                color:
                currentTitleColor,
                fontWeight:
                FontWeight.w800,
              ),
            ),
            actions: [
              IconButton(
                onPressed:
                ThemeController
                    .toggleTheme,
                tooltip: isDark
                    ? 'Switch to Light Mode'
                    : 'Switch to Dark Mode',
                icon: Icon(
                  isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: isDark
                      ? neonBlue
                      : neonPurple,
                ),
              ),
              IconButton(
                onPressed:
                _callAgent,
                tooltip:
                'Call Agent',
                icon:
                const Icon(
                  Icons.call_rounded,
                  color: neonBlue,
                ),
              ),
              IconButton(
                onPressed:
                _contactUs,
                tooltip:
                'Contact Us',
                icon:
                const Icon(
                  Icons.chat_rounded,
                  color: neonPurple,
                ),
              ),
            ],
          ),
          floatingActionButton:
          FloatingActionButton.extended(
            onPressed:
            _callAgent,
            backgroundColor:
            neonBlue,
            foregroundColor:
            currentFabForeground,
            icon:
            const Icon(
              Icons.call_rounded,
            ),
            label:
            const Text(
              'Call Agent',
              style: TextStyle(
                fontWeight:
                FontWeight.w800,
              ),
            ),
          ),
          body: _NeonBackground(
            isDark: isDark,
            child: SafeArea(
              top: false,
              child:
              SingleChildScrollView(
                physics:
                const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    _buildHero(),
                    _buildAdvantages(),
                    ...List.generate(
                      _processSections.length,
                          (index) =>
                          _buildProcessSection(
                            _processSections[index],
                            index,
                          ),
                    ),
                    _buildUniversities(),
                    _buildContact(),
                    _buildOfficeMaps(),
                    _buildFooter(),
                    const SizedBox(height: 92),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AdvantageItem {
  final IconData icon;
  final String title;
  final String description;

  const _AdvantageItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _ProcessSection {
  final String number;
  final String eyebrow;
  final String title;
  final String description;
  final List<_ProcessItem> items;

  const _ProcessSection({
    required this.number,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.items,
  });
}

class _ProcessItem {
  final IconData icon;
  final String? step;
  final String title;
  final String description;

  const _ProcessItem({
    required this.icon,
    this.step,
    required this.title,
    required this.description,
  });
}

class _UniversityLogo {
  final String name;
  final String image;

  const _UniversityLogo({
    required this.name,
    required this.image,
  });
}

class _NeonBackground
    extends StatefulWidget {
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
    with
        SingleTickerProviderStateMixin {
  late final AnimationController
  _controller;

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
  Widget build(
      BuildContext context,
      ) {
    return Stack(
      children: [
        Positioned.fill(
          child:
          AnimatedBuilder(
            animation:
            _controller,
            builder:
                (context, child) {
              return CustomPaint(
                painter:
                _NeonPainter(
                  _controller.value,
                  isDark:
                  widget.isDark,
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
                  widget.isDark
                      ? const Color(
                    0xFF050816,
                  ).withOpacity(.84)
                      : const Color(
                    0xFFF4F9FF,
                  ).withOpacity(.94),
                  widget.isDark
                      ? const Color(
                    0xFF050816,
                  ).withOpacity(.96)
                      : const Color(
                    0xFFF4F9FF,
                  ).withOpacity(.98),
                ],
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _NeonPainter
    extends CustomPainter {
  final double progress;
  final bool isDark;

  _NeonPainter(
      this.progress, {
        required this.isDark,
      });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final random = math.Random(41);

    final dotPaint = Paint()
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .6;

    for (int i = 0; i < 95; i++) {
      final x =
          random.nextDouble() * size.width;

      final baseY =
          random.nextDouble() * size.height;

      final y =
          (baseY +
              progress * 28 +
              i * 1.7) %
              size.height;

      final radius =
          random.nextDouble() * 1.5 + .25;

      dotPaint.color = i.isEven
          ? const Color(0xFF00E5FF).withOpacity(
        isDark ? .18 : .07,
      )
          : const Color(0xFF8B5CF6).withOpacity(
        isDark ? .14 : .06,
      );

      canvas.drawCircle(
        Offset(x, y),
        radius,
        dotPaint,
      );
    }

    const gridSpacing = 55.0;

    linePaint.color =
        const Color(0xFF00E5FF).withOpacity(
          isDark ? .025 : .015,
        );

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

    final glowPaint = Paint()
      ..shader =
      RadialGradient(
        colors: [
          const Color(0xFF00E5FF).withOpacity(
            isDark ? .10 : .035,
          ),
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

    final glowPaint2 = Paint()
      ..shader =
      RadialGradient(
        colors: [
          const Color(0xFF8B5CF6).withOpacity(
            isDark ? .08 : .03,
          ),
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
    return oldDelegate.progress != progress ||
        oldDelegate.isDark != isDark;
  }
}