import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInFranceScreen extends StatefulWidget {
  const StudyInFranceScreen({super.key});

  @override
  State<StudyInFranceScreen> createState() =>
      _StudyInFranceScreenState();
}

class _StudyInFranceScreenState
    extends State<StudyInFranceScreen> {
  static const darkBackground =
  Color(0xFF050816);

  static const cardBackground =
  Color(0xFF0D1326);

  static const neonBlue =
  Color(0xFF00E5FF);

  static const neonPurple =
  Color(0xFF8B5CF6);

  static const textWhite =
  Color(0xFFF7FBFF);

  static const mutedText =
  Color(0xFFB9C7DE);

  bool get _isDark =>
      ThemeController.isDark;

  Color get _cardColor =>
      _isDark
          ? cardBackground
          : Colors.white;

  Color get _primaryText =>
      _isDark
          ? textWhite
          : const Color(0xFF12335A);

  Color get _secondaryText =>
      _isDark
          ? mutedText
          : const Color(0xFF4F6480);

  Color get _softSurface =>
      _isDark
          ? Colors.white.withOpacity(.025)
          : const Color(0xFFF7FBFF);

  Color get _borderColor =>
      _isDark
          ? Colors.white.withOpacity(.08)
          : const Color(0xFFD9EAF7);

  final ScrollController
  _universityController =
  ScrollController();

  Timer? _universityTimer;

  // =========================================================
  // WHY FRANCE
  // =========================================================

  final List<_AdvantageItem>
  _advantages = const [
    _AdvantageItem(
      icon: Icons.school_rounded,
      title: 'Quality education',
      description:
      'Explore Bachelor’s and Master’s opportunities across public and private universities.',
    ),
    _AdvantageItem(
      icon: Icons.payments_rounded,
      title: 'Affordable public options',
      description:
      'Public university fees can range from €250 to €6,000 per year.',
    ),
    _AdvantageItem(
      icon: Icons.public_rounded,
      title: 'International exposure',
      description:
      'Choose a study path around your academic record, field and goals.',
    ),
    _AdvantageItem(
      icon: Icons.work_history_rounded,
      title: 'Career opportunities',
      description:
      'Prepare a stronger application with the right evidence behind your profile.',
    ),
  ];

  // =========================================================
  // STUDY OPTIONS
  // =========================================================

  final List<_StudyOption>
  _studyOptions = const [
    _StudyOption(
      icon: Icons.school_rounded,
      eyebrow:
      'UNDERGRADUATE + POSTGRADUATE',
      title:
      'Bachelor’s and Master’s',
      description:
      'Start or continue your international academic journey with a program matched to your profile.',
    ),
    _StudyOption(
      icon: Icons.account_balance_rounded,
      eyebrow:
      'UNIVERSITY TYPE',
      title:
      'Public universities',
      description:
      'Lower fee ranges for strong and good academic profiles.',
    ),
    _StudyOption(
      icon: Icons.business_rounded,
      eyebrow:
      'UNIVERSITY TYPE',
      title:
      'Private universities',
      description:
      'Options available for CGPA 2.5 and above.',
    ),
    _StudyOption(
      icon: Icons.travel_explore_rounded,
      eyebrow:
      'PROFILE-LED',
      title:
      'France 2027 Visa guidance',
      description:
      'Choose the right admission and visa path around your academic profile and budget.',
    ),
  ];

  // =========================================================
  // APPLICATION PROCESS
  // =========================================================

  final List<_ProcessItem>
  _applicationProcess = const [
    _ProcessItem(
      icon: Icons.analytics_rounded,
      title:
      'Profile assessment',
      description:
      'Review CGPA, field and documents.',
    ),
    _ProcessItem(
      icon: Icons.account_balance_rounded,
      title:
      'University selection',
      description:
      'Check viable programs first.',
    ),
    _ProcessItem(
      icon: Icons.send_rounded,
      title:
      'Application',
      description:
      'Prepare and submit the file.',
    ),
    _ProcessItem(
      icon: Icons.record_voice_over_rounded,
      title:
      'Admission',
      description:
      'Complete the initial interview.',
    ),
    _ProcessItem(
      icon: Icons.fact_check_rounded,
      title:
      'France visa process',
      description:
      'Prepare the visa submission.',
    ),
    _ProcessItem(
      icon: Icons.flight_takeoff_rounded,
      title:
      'Departure',
      description:
      'Move forward with confidence.',
    ),
  ];

  // =========================================================
  // FAQ
  // =========================================================

  final List<_FaqItem>
  _faqs = const [
    _FaqItem(
      question:
      'Does admission depend on an interview?',
      answer:
      'Yes. Admission depends on the initial interview.',
    ),
    _FaqItem(
      question:
      'Is the initial deposit the same everywhere?',
      answer:
      'The source page does not provide a separate answer for this question.',
    ),
    _FaqItem(
      question:
      'What gap is preferred?',
      answer:
      'The source page lists this as a key question but does not provide a visible answer.',
    ),
    _FaqItem(
      question:
      'What should be checked before confirming?',
      answer:
      'The source page lists this as a key question but does not provide a visible answer.',
    ),
  ];

  // =========================================================
  // PARTNER UNIVERSITIES
  // =========================================================

  final List<_UniversityLogo>
  _universities = const [
    _UniversityLogo(
      name:
      'Harvard University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Harvard-University.png',
    ),
    _UniversityLogo(
      name: 'MIT',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    ),
    _UniversityLogo(
      name: 'University of Oxford',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Oxford.png',
    ),
    _UniversityLogo(
      name:
      'University of Cambridge',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Cambridge-scaled.png',
    ),
    _UniversityLogo(
      name:
      'Imperial College London',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Imperial-College-London-scaled.png',
    ),
    _UniversityLogo(
      name:
      'Tsinghua University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Tsinghua-University.png',
    ),
    _UniversityLogo(
      name:
      'Monash University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/monash-university-seeklogo.png',
    ),
    _UniversityLogo(
      name:
      'Peking University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/peking-university-seeklogo.png',
    ),
    _UniversityLogo(
      name:
      'Princeton University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/princeton-university-seeklogo.png',
    ),
    _UniversityLogo(
      name:
      'University of Edinburgh',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-edinburgh-seeklogo.png',
    ),
    _UniversityLogo(
      name:
      'Australian National University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/australian-national-university-seeklogo.png',
    ),
    _UniversityLogo(
      name:
      'University of Sydney',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-sydney-seeklogo.png',
    ),
  ];

  // =========================================================
  // INIT
  // =========================================================

  @override
  void initState() {
    super.initState();

    _universityTimer =
        Timer.periodic(
          const Duration(
            milliseconds: 35,
          ),
              (_) {
            if (!_universityController
                .hasClients ||
                !_universityController
                    .position
                    .hasContentDimensions) {
              return;
            }

            final max =
                _universityController
                    .position
                    .maxScrollExtent;

            if (max <= 0) {
              return;
            }

            final next =
                _universityController
                    .offset +
                    0.7;

            if (next >= max) {
              _universityController
                  .jumpTo(0);
            } else {
              _universityController
                  .jumpTo(next);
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

  // =========================================================
  // URL
  // =========================================================

  Future<void> _launch(
      Uri uri) async {
    try {
      await launchUrl(
        uri,
        mode:
        LaunchMode.externalApplication,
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
      Uri.parse(
        'tel:+923111101421',
      ),
    );
  }

  Future<void> _openMap(
      String address) async {
    final encoded =
    Uri.encodeComponent(
      address,
    );

    await _launch(
      Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$encoded',
      ),
    );
  }

  // =========================================================
  // NETWORK IMAGE
  // =========================================================

  Widget _networkImage(
      String url, {
        double? height,
        BoxFit fit =
            BoxFit.cover,
        BorderRadius? radius,
      }) {
    final borderRadius =
        radius ??
            BorderRadius.circular(
              20,
            );

    return ClipRRect(
      borderRadius:
      borderRadius,
      child: Image.network(
        url,
        width:
        double.infinity,
        height:
        height,
        fit:
        fit,
        errorBuilder:
            (
            context,
            error,
            stackTrace,
            ) {
          return Container(
            width:
            double.infinity,
            height:
            height,
            decoration:
            BoxDecoration(
              borderRadius:
              borderRadius,
              color:
              _cardColor,
              border:
              Border.all(
                color:
                neonBlue.withOpacity(
                  .25,
                ),
              ),
            ),
            child:
            const Icon(
              Icons
                  .image_not_supported_outlined,
              color:
              neonBlue,
              size:
              44,
            ),
          );
        },
        loadingBuilder:
            (
            context,
            child,
            progress,
            ) {
          if (progress ==
              null) {
            return child;
          }

          return Container(
            width:
            double.infinity,
            height:
            height,
            decoration:
            BoxDecoration(
              color:
              _cardColor,
              borderRadius:
              borderRadius,
            ),
            child:
            const Center(
              child:
              CircularProgressIndicator(
                color:
                neonBlue,
                strokeWidth:
                2,
              ),
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // SECTION HEADER
  // =========================================================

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
              width:
              28,
              height:
              2,
              margin:
              const EdgeInsets.only(
                right:
                10,
              ),
              decoration:
              BoxDecoration(
                color:
                neonBlue,
                borderRadius:
                BorderRadius.circular(
                  10,
                ),
                boxShadow: [
                  BoxShadow(
                    color:
                    neonBlue.withOpacity(
                      .65,
                    ),
                    blurRadius:
                    9,
                  ),
                ],
              ),
            ),
            Flexible(
              child:
              Text(
                eyebrow,
                style:
                const TextStyle(
                  color:
                  neonBlue,
                  fontSize:
                  11,
                  fontWeight:
                  FontWeight.w800,
                  letterSpacing:
                  1.7,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height:
          13,
        ),
        ShaderMask(
          shaderCallback:
              (bounds) =>
              const LinearGradient(
                colors: [
                  neonBlue,
                  neonPurple,
                ],
              ).createShader(
                bounds,
              ),
          child:
          Text(
            title,
            style:
            const TextStyle(
              color:
              Colors.white,
              fontSize:
              32,
              height:
              1.12,
              fontWeight:
              FontWeight.w800,
            ),
          ),
        ),
        if (description !=
            null) ...[
          const SizedBox(
            height:
            12,
          ),
          Text(
            description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              15,
              height:
              1.65,
            ),
          ),
        ],
      ],
    );
  }

  // =========================================================
  // SECTION CARD
  // =========================================================

  Widget _sectionCard({
    required Widget child,
  }) {
    return Container(
      width:
      double.infinity,
      padding:
      const EdgeInsets.all(
        20,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? cardBackground
            .withOpacity(
          .42,
        )
            : Colors.white,
        borderRadius:
        BorderRadius.circular(
          28,
        ),
        border:
        Border.all(
          color:
          _borderColor,
        ),
      ),
      child:
      child,
    );
  }

  // =========================================================
  // HERO
  // =========================================================

  Widget _buildHero() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        32,
      ),
      child:
      LayoutBuilder(
        builder:
            (
            context,
            constraints,
            ) {
          final wide =
              constraints
                  .maxWidth >=
                  820;

          final content =
          Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              Row(
                children: [
                  Container(
                    width:
                    24,
                    height:
                    2,
                    decoration:
                    BoxDecoration(
                      color:
                      neonBlue,
                      borderRadius:
                      BorderRadius
                          .circular(
                        4,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width:
                    10,
                  ),
                  const Text(
                    'FRANCE 2027 INTAKE',
                    style:
                    TextStyle(
                      color:
                      neonBlue,
                      fontSize:
                      11,
                      fontWeight:
                      FontWeight.w800,
                      letterSpacing:
                      1.8,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height:
                18,
              ),
              ShaderMask(
                shaderCallback:
                    (bounds) =>
                    const LinearGradient(
                      colors: [
                        neonBlue,
                        neonPurple,
                      ],
                    ).createShader(
                      bounds,
                    ),
                child:
                const Text(
                  'Study in France\n'
                      'Plan it right',
                  style:
                  TextStyle(
                    color:
                    Colors.white,
                    fontSize:
                    48,
                    height:
                    .98,
                    letterSpacing:
                    -1.5,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(
                height:
                20,
              ),
              Text(
                'Complete consultancy support for Pakistani students pursuing Bachelor’s and Master’s degrees to study in France, from profile assessment to admission and visa guidance.',
                style:
                TextStyle(
                  color:
                  _secondaryText,
                  fontSize:
                  15,
                  height:
                  1.7,
                ),
              ),
              const SizedBox(
                height:
                20,
              ),
              Row(
                children: [
                  Expanded(
                    child:
                    ElevatedButton
                        .icon(
                      onPressed:
                      _contactUs,
                      style:
                      ElevatedButton
                          .styleFrom(
                        backgroundColor:
                        neonBlue,
                        foregroundColor:
                        darkBackground,
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal:
                          18,
                          vertical:
                          14,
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
                      icon:
                      const Icon(
                        Icons
                            .chat_rounded,
                        size:
                        18,
                      ),
                      label:
                      const Text(
                        'Contact Us ↗',
                        style:
                        TextStyle(
                          fontWeight:
                          FontWeight
                              .w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width:
                    12,
                  ),
                  IconButton(
                    onPressed:
                    _callAgent,
                    tooltip:
                    'Call Agent',
                    style:
                    IconButton
                        .styleFrom(
                      backgroundColor:
                      neonPurple
                          .withOpacity(
                        .16,
                      ),
                      side:
                      BorderSide(
                        color:
                        neonPurple
                            .withOpacity(
                          .45,
                        ),
                      ),
                    ),
                    icon:
                    const Icon(
                      Icons
                          .call_rounded,
                      color:
                      textWhite,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height:
                22,
              ),
              Wrap(
                spacing:
                12,
                runSpacing:
                12,
                children: [
                  _miniInfo(
                    'Bachelor’s + Master’s',
                    'Profile-led university selection',
                  ),
                  _miniInfo(
                    'France 2027',
                    'Admission and visa guidance',
                  ),
                ],
              ),
            ],
          );

          final image =
          Container(
            decoration:
            BoxDecoration(
              borderRadius:
              BorderRadius.circular(
                26,
              ),
              border:
              Border.all(
                color:
                neonBlue.withOpacity(
                  .35,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color:
                  neonBlue.withOpacity(
                    .16,
                  ),
                  blurRadius:
                  30,
                  spreadRadius:
                  2,
                ),
                BoxShadow(
                  color:
                  neonPurple.withOpacity(
                    .12,
                  ),
                  blurRadius:
                  50,
                  spreadRadius:
                  4,
                ),
              ],
            ),
            child:
            _networkImage(
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/f1.png',
              radius:
              BorderRadius
                  .circular(
                26,
              ),
              fit:
              BoxFit.cover,
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment
                  .center,
              children: [
                Expanded(
                  child:
                  content,
                ),
                const SizedBox(
                  width:
                  28,
                ),
                Expanded(
                  child:
                  image,
                ),
              ],
            );
          }

          return Column(
            children: [
              content,
              const SizedBox(
                height:
                24,
              ),
              image,
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // MINI INFO
  // =========================================================

  Widget _miniInfo(
      String strong,
      String small,
      ) {
    return Container(
      width:
      270,
      padding:
      const EdgeInsets.symmetric(
        horizontal:
        15,
        vertical:
        13,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .03,
        )
            : const Color(
          0xFFEAF4FF,
        ),
        borderRadius:
        BorderRadius.circular(
          16,
        ),
        border:
        Border.all(
          color:
          neonBlue.withOpacity(
            .14,
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Text(
            strong,
            style:
            TextStyle(
              color:
              _primaryText,
              fontWeight:
              FontWeight.w700,
              fontSize:
              12,
            ),
          ),
          const SizedBox(
            height:
            4,
          ),
          Text(
            small,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              11,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // WHY FRANCE SECTION
  // =========================================================

  Widget _buildWhyFrance() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'WHY FRANCE',
              title:
              'A degree with a wider horizon',
              description:
              'Build an international academic profile with a clear plan for applications, admission and the France visa process.',
            ),
            const SizedBox(
              height:
              22,
            ),
            LayoutBuilder(
              builder:
                  (
                  context,
                  constraints,
                  ) {
                final columns =
                constraints
                    .maxWidth >=
                    900
                    ? 4
                    : constraints
                    .maxWidth >=
                    560
                    ? 2
                    : 1;

                final width =
                    (constraints
                        .maxWidth -
                        ((columns -
                            1) *
                            12)) /
                        columns;

                return Wrap(
                  spacing:
                  12,
                  runSpacing:
                  12,
                  children:
                  _advantages
                      .map(
                        (
                        item,
                        ) =>
                        SizedBox(
                          width:
                          width,
                          child:
                          _advantageCard(
                            item,
                          ),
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
      _AdvantageItem item) {
    return Container(
      padding:
      const EdgeInsets.all(
        18,
      ),
      decoration:
      BoxDecoration(
        gradient:
        LinearGradient(
          begin:
          Alignment.topLeft,
          end:
          Alignment.bottomRight,
          colors: [
            _cardColor,
            _isDark
                ? neonPurple
                .withOpacity(
              .05,
            )
                : const Color(
              0xFFF8FBFF,
            ),
          ],
        ),
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border:
        Border.all(
          color:
          neonBlue.withOpacity(
            .16,
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Container(
            width:
            48,
            height:
            48,
            decoration:
            BoxDecoration(
              color:
              neonBlue.withOpacity(
                .08,
              ),
              borderRadius:
              BorderRadius.circular(
                14,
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
            Icon(
              item.icon,
              color:
              neonBlue,
              size:
              24,
            ),
          ),
          const SizedBox(
            height:
            17,
          ),
          Text(
            item.title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              17,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          const SizedBox(
            height:
            8,
          ),
          Text(
            item.description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              13,
              height:
              1.6,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // STUDY OPTIONS
  // =========================================================

  Widget _buildStudyOptions() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'STUDY OPTIONS',
              title:
              'Pick Your Route to Study in France',
              description:
              'Four practical pathways designed for Bachelor’s and Master’s applicants who want to study in France, with guidance to help you choose the right university, program, and admission route.',
            ),
            const SizedBox(
              height:
              22,
            ),
            LayoutBuilder(
              builder:
                  (
                  context,
                  constraints,
                  ) {
                final columns =
                constraints
                    .maxWidth >=
                    900
                    ? 4
                    : constraints
                    .maxWidth >=
                    560
                    ? 2
                    : 1;

                final width =
                    (constraints
                        .maxWidth -
                        ((columns -
                            1) *
                            12)) /
                        columns;

                return Wrap(
                  spacing:
                  12,
                  runSpacing:
                  12,
                  children:
                  _studyOptions
                      .map(
                        (
                        option,
                        ) =>
                        SizedBox(
                          width:
                          width,
                          child:
                          _studyOptionCard(
                            option,
                          ),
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

  Widget _studyOptionCard(
      _StudyOption option) {
    return Container(
      padding:
      const EdgeInsets.all(
        18,
      ),
      decoration:
      BoxDecoration(
        color:
        _cardColor,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border:
        Border.all(
          color:
          neonPurple.withOpacity(
            .16,
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Container(
            width:
            48,
            height:
            48,
            decoration:
            BoxDecoration(
              color:
              neonPurple.withOpacity(
                .08,
              ),
              borderRadius:
              BorderRadius.circular(
                14,
              ),
              border:
              Border.all(
                color:
                neonPurple.withOpacity(
                  .22,
                ),
              ),
            ),
            child:
            Icon(
              option.icon,
              color:
              neonPurple,
              size:
              23,
            ),
          ),
          const SizedBox(
            height:
            14,
          ),
          Text(
            option.eyebrow,
            style:
            const TextStyle(
              color:
              neonBlue,
              fontSize:
              10,
              fontWeight:
              FontWeight.w800,
              letterSpacing:
              1.2,
            ),
          ),
          const SizedBox(
            height:
            7,
          ),
          Text(
            option.title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              17,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          const SizedBox(
            height:
            8,
          ),
          Text(
            option.description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              13,
              height:
              1.6,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FRANCE PACKAGE
  // =========================================================

  Widget _buildFrancePackage() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'FRANCE 2027 PACKAGE',
              title:
              'Choose with clarity',
              description:
              'Eligibility and budget guidelines presented as a clean decision view, not a poster.',
            ),
            const SizedBox(
              height:
              22,
            ),

            LayoutBuilder(
              builder:
                  (
                  context,
                  constraints,
                  ) {
                if (constraints
                    .maxWidth >=
                    800) {
                  return Row(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      Expanded(
                        child:
                        _eligibilityCard(),
                      ),
                      const SizedBox(
                        width:
                        14,
                      ),
                      Expanded(
                        child:
                        _budgetCard(),
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    _eligibilityCard(),
                    const SizedBox(
                      height:
                      14,
                    ),
                    _budgetCard(),
                  ],
                );
              },
            ),

            const SizedBox(
              height:
              14,
            ),

            LayoutBuilder(
              builder:
                  (
                  context,
                  constraints,
                  ) {
                if (constraints
                    .maxWidth >=
                    800) {
                  return Row(
                    children: [
                      Expanded(
                        child:
                        _routeCard(
                          title:
                          'Public university route',
                          rows: const [
                            [
                              '3.5–4.0',
                              '€250–€4,000 / yr',
                            ],
                            [
                              '3.1–3.4',
                              '€4,000–€6,000 / yr',
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(
                        width:
                        14,
                      ),
                      Expanded(
                        child:
                        _routeCard(
                          title:
                          'Private university route',
                          rows: const [
                            [
                              '2.6 and above',
                              '€8,000–€16,000 / yr',
                            ],
                            [
                              'Initial deposit',
                              '€3,000, up to 50%',
                            ],
                          ],
                        ),
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    _routeCard(
                      title:
                      'Public university route',
                      rows: const [
                        [
                          '3.5–4.0',
                          '€250–€4,000 / yr',
                        ],
                        [
                          '3.1–3.4',
                          '€4,000–€6,000 / yr',
                        ],
                      ],
                    ),
                    const SizedBox(
                      height:
                      14,
                    ),
                    _routeCard(
                      title:
                      'Private university route',
                      rows: const [
                        [
                          '2.6 and above',
                          '€8,000–€16,000 / yr',
                        ],
                        [
                          'Initial deposit',
                          '€3,000, up to 50%',
                        ],
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _eligibilityCard() {
    return Container(
      padding:
      const EdgeInsets.all(
        18,
      ),
      decoration:
      BoxDecoration(
        color:
        _cardColor,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border:
        Border.all(
          color:
          neonBlue.withOpacity(
            .16,
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _numberHeading(
            '01',
            'CGPA ELIGIBILITY',
          ),
          const SizedBox(
            height:
            18,
          ),
          _eligibilityRow(
            'CGPA 3.5–4.0',
            'Public',
            '€250–€4,000 / yr',
            'Strong profile, wide choice',
          ),
          _divider(),
          _eligibilityRow(
            'CGPA 3.1–3.4',
            'Public',
            '€4,000–€6,000 / yr',
            'Good profile, moderate fees',
          ),
          _divider(),
          _eligibilityRow(
            'CGPA 2.6+',
            'Private',
            '€8,000–€16,000 / yr',
            'Eligible for private universities',
          ),
          const SizedBox(
            height:
            15,
          ),
          _notice(
            'Initial deposit: ',
            '€3,000, up to 50% of the full annual fee, depending on the university.',
          ),
        ],
      ),
    );
  }

  Widget _eligibilityRow(
      String cgpa,
      String type,
      String fee,
      String note,
      ) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment
          .start,
      children: [
        Expanded(
          flex:
          5,
          child:
          Text(
            cgpa,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              13,
              fontWeight:
              FontWeight.w800,
            ),
          ),
        ),
        Expanded(
          flex:
          6,
          child:
          Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              Text(
                type,
                style:
                const TextStyle(
                  color:
                  neonBlue,
                  fontWeight:
                  FontWeight.w800,
                  fontSize:
                  13,
                ),
              ),
              const SizedBox(
                height:
                3,
              ),
              Text(
                fee,
                style:
                TextStyle(
                  color:
                  _primaryText,
                  fontSize:
                  12,
                  fontWeight:
                  FontWeight.w700,
                ),
              ),
              const SizedBox(
                height:
                3,
              ),
              Text(
                note,
                style:
                TextStyle(
                  color:
                  _secondaryText,
                  fontSize:
                  11,
                  height:
                  1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _budgetCard() {
    return Container(
      padding:
      const EdgeInsets.all(
        18,
      ),
      decoration:
      BoxDecoration(
        color:
        _cardColor,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border:
        Border.all(
          color:
          neonPurple.withOpacity(
            .16,
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _numberHeading(
            '02',
            'BUDGET GUIDELINES',
          ),
          const SizedBox(
            height:
            18,
          ),
          _budgetRow(
            'Public package',
            '7–15 lacs',
            'University fee: €250–€6,000 / yr',
          ),
          _divider(),
          _budgetRow(
            'Private package',
            '20–30 lacs',
            'University fee: €8,000–€16,000 / yr',
          ),
        ],
      ),
    );
  }

  Widget _budgetRow(
      String title,
      String budget,
      String fee,
      ) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment
          .start,
      children: [
        Expanded(
          child:
          Text(
            title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              13,
              fontWeight:
              FontWeight.w800,
            ),
          ),
        ),
        Expanded(
          child:
          Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .end,
            children: [
              Text(
                budget,
                style:
                const TextStyle(
                  color:
                  neonBlue,
                  fontSize:
                  16,
                  fontWeight:
                  FontWeight.w900,
                ),
              ),
              const SizedBox(
                height:
                4,
              ),
              Text(
                fee,
                textAlign:
                TextAlign.right,
                style:
                TextStyle(
                  color:
                  _secondaryText,
                  fontSize:
                  11,
                  height:
                  1.45,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _routeCard({
    required String title,
    required List<
        List<String>> rows,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(
        18,
      ),
      decoration:
      BoxDecoration(
        color:
        _softSurface,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border:
        Border.all(
          color:
          neonBlue.withOpacity(
            .14,
          ),
        ),
      ),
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
              _primaryText,
              fontSize:
              17,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          const SizedBox(
            height:
            12,
          ),
          ...rows.map(
                (
                row,
                ) =>
                Padding(
                  padding:
                  const EdgeInsets.only(
                    bottom:
                    10,
                  ),
                  child:
                  Row(
                    children: [
                      Expanded(
                        child:
                        Text(
                          row[0],
                          style:
                          const TextStyle(
                            color:
                            neonBlue,
                            fontSize:
                            12,
                            fontWeight:
                            FontWeight.w800,
                          ),
                        ),
                      ),
                      Expanded(
                        child:
                        Text(
                          row[1],
                          textAlign:
                          TextAlign.right,
                          style:
                          TextStyle(
                            color:
                            _secondaryText,
                            fontSize:
                            12,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }

  Widget _numberHeading(
      String number,
      String title,
      ) {
    return Row(
      children: [
        Container(
          width:
          42,
          height:
          42,
          alignment:
          Alignment.center,
          decoration:
          BoxDecoration(
            shape:
            BoxShape.circle,
            gradient:
            const LinearGradient(
              colors: [
                neonBlue,
                neonPurple,
              ],
            ),
          ),
          child:
          Text(
            number,
            style:
            const TextStyle(
              color:
              darkBackground,
              fontWeight:
              FontWeight.w900,
              fontSize:
              13,
            ),
          ),
        ),
        const SizedBox(
          width:
          12,
        ),
        Expanded(
          child:
          Text(
            title,
            style:
            const TextStyle(
              color:
              neonBlue,
              fontSize:
              12,
              fontWeight:
              FontWeight.w900,
              letterSpacing:
              1.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return Container(
      height:
      1,
      margin:
      const EdgeInsets.symmetric(
        vertical:
        13,
      ),
      color:
      _borderColor,
    );
  }

  Widget _notice(
      String heading,
      String text,
      ) {
    return Container(
      width:
      double.infinity,
      padding:
      const EdgeInsets.all(
        13,
      ),
      decoration:
      BoxDecoration(
        color:
        neonBlue.withOpacity(
          .05,
        ),
        borderRadius:
        BorderRadius.circular(
          14,
        ),
        border:
        Border.all(
          color:
          neonBlue.withOpacity(
            .15,
          ),
        ),
      ),
      child:
      RichText(
        text:
        TextSpan(
          children: [
            TextSpan(
              text:
              heading,
              style:
              const TextStyle(
                color:
                neonBlue,
                fontWeight:
                FontWeight.w900,
                fontSize:
                12,
              ),
            ),
            TextSpan(
              text:
              text,
              style:
              TextStyle(
                color:
                _secondaryText,
                fontSize:
                12,
                height:
                1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // FINANCIAL REQUIREMENT
  // =========================================================

  Widget _buildFinancialRequirement() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child:
      _sectionCard(
        child:
        LayoutBuilder(
          builder:
              (
              context,
              constraints,
              ) {
            final wide =
                constraints.maxWidth >=
                    800;

            final left =
            Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                _sectionHeader(
                  eyebrow:
                  'FINANCIAL REQUIREMENT',
                  title:
                  'Make your funds easy to justify',
                  description:
                  'The reference guidance requires a bank statement of 35 lacs plus the remaining fee in an account running for 6 months, with the last 3 months maintained. The statement should be in the name of a blood relative per NADRA FRC.',
                ),
              ],
            );

            final right =
            Container(
              padding:
              const EdgeInsets.all(
                22,
              ),
              decoration:
              BoxDecoration(
                gradient:
                LinearGradient(
                  begin:
                  Alignment.topLeft,
                  end:
                  Alignment.bottomRight,
                  colors: [
                    neonBlue
                        .withOpacity(
                      .07,
                    ),
                    neonPurple
                        .withOpacity(
                      .06,
                    ),
                  ],
                ),
                borderRadius:
                BorderRadius.circular(
                  22,
                ),
                border:
                Border.all(
                  color:
                  neonBlue.withOpacity(
                    .18,
                  ),
                ),
              ),
              child:
              Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  ShaderMask(
                    shaderCallback:
                        (
                        bounds,
                        ) =>
                        const LinearGradient(
                          colors: [
                            neonBlue,
                            neonPurple,
                          ],
                        ).createShader(
                          bounds,
                        ),
                    child:
                    const Text(
                      '35 lacs+',
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                        fontSize:
                        40,
                        fontWeight:
                        FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height:
                    10,
                  ),
                  Text(
                    'Preferable Your remaining fee, maintained and supported with a justifiable source of funds.',
                    style:
                    TextStyle(
                      color:
                      _secondaryText,
                      fontSize:
                      14,
                      height:
                      1.6,
                    ),
                  ),
                  const SizedBox(
                    height:
                    12,
                  ),
                  Text(
                    'Generally, 35 lacs represents living expense. Remaining fee is decided after the offer letter.',
                    style:
                    TextStyle(
                      color:
                      _secondaryText,
                      fontSize:
                      12,
                      height:
                      1.55,
                    ),
                  ),
                ],
              ),
            );

            if (wide) {
              return Row(
                crossAxisAlignment:
                CrossAxisAlignment
                    .center,
                children: [
                  Expanded(
                    child:
                    left,
                  ),
                  const SizedBox(
                    width:
                    28,
                  ),
                  Expanded(
                    child:
                    right,
                  ),
                ],
              );
            }

            return Column(
              children: [
                left,
                const SizedBox(
                  height:
                  20,
                ),
                right,
              ],
            );
          },
        ),
      ),
    );
  }

  // =========================================================
  // APPLICATION PROCESS
  // =========================================================

  Widget _buildApplicationProcess() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'APPLICATION PROCESS',
              title:
              'One clear path to departure',
              description:
              'Each stage builds on the last, so you know what happens next.',
            ),
            const SizedBox(
              height:
              22,
            ),
            LayoutBuilder(
              builder:
                  (
                  context,
                  constraints,
                  ) {
                final columns =
                constraints
                    .maxWidth >=
                    900
                    ? 3
                    : constraints
                    .maxWidth >=
                    560
                    ? 2
                    : 1;

                final width =
                    (constraints
                        .maxWidth -
                        ((columns -
                            1) *
                            12)) /
                        columns;

                return Wrap(
                  spacing:
                  12,
                  runSpacing:
                  12,
                  children:
                  List.generate(
                    _applicationProcess
                        .length,
                        (
                        index,
                        ) {
                      return SizedBox(
                        width:
                        width,
                        child:
                        _processCard(
                          _applicationProcess[
                          index],
                          index,
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _processCard(
      _ProcessItem item,
      int index,
      ) {
    final accent =
    index.isEven
        ? neonBlue
        : neonPurple;

    return Container(
      padding:
      const EdgeInsets.all(
        18,
      ),
      decoration:
      BoxDecoration(
        color:
        _cardColor,
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border:
        Border.all(
          color:
          accent.withOpacity(
            .17,
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Row(
            children: [
              Container(
                width:
                42,
                height:
                42,
                alignment:
                Alignment.center,
                decoration:
                BoxDecoration(
                  shape:
                  BoxShape.circle,
                  color:
                  accent.withOpacity(
                    .08,
                  ),
                  border:
                  Border.all(
                    color:
                    accent.withOpacity(
                      .25,
                    ),
                  ),
                ),
                child:
                Text(
                  '${index + 1}'
                      .padLeft(
                    2,
                    '0',
                  ),
                  style:
                  TextStyle(
                    color:
                    accent,
                    fontSize:
                    12,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(
                width:
                12,
              ),
              Expanded(
                child:
                Text(
                  item.title,
                  style:
                  TextStyle(
                    color:
                    _primaryText,
                    fontSize:
                    16,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height:
            12,
          ),
          Text(
            item.description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              13,
              height:
              1.6,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FAQ
  // =========================================================

  Widget _buildFaq() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'QUESTIONS, ANSWERED',
              title:
              'Less guesswork. Better decisions.',
              description:
              'The details matter. Here are the key points from the France 2027 guidance.',
            ),
            const SizedBox(
              height:
              20,
            ),
            ...List.generate(
              _faqs.length,
                  (
                  index,
                  ) {
                final faq =
                _faqs[index];

                return Padding(
                  padding:
                  EdgeInsets.only(
                    bottom:
                    index ==
                        _faqs.length -
                            1
                        ? 0
                        : 10,
                  ),
                  child:
                  Container(
                    padding:
                    const EdgeInsets.all(
                      17,
                    ),
                    decoration:
                    BoxDecoration(
                      color:
                      _softSurface,
                      borderRadius:
                      BorderRadius.circular(
                        18,
                      ),
                      border:
                      Border.all(
                        color:
                        neonBlue
                            .withOpacity(
                          .14,
                        ),
                      ),
                    ),
                    child:
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        Row(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Container(
                              width:
                              34,
                              height:
                              34,
                              alignment:
                              Alignment
                                  .center,
                              decoration:
                              BoxDecoration(
                                color:
                                neonPurple
                                    .withOpacity(
                                  .08,
                                ),
                                borderRadius:
                                BorderRadius
                                    .circular(
                                  10,
                                ),
                              ),
                              child:
                              const Icon(
                                Icons
                                    .help_outline_rounded,
                                color:
                                neonPurple,
                                size:
                                19,
                              ),
                            ),
                            const SizedBox(
                              width:
                              10,
                            ),
                            Expanded(
                              child:
                              Text(
                                faq.question,
                                style:
                                TextStyle(
                                  color:
                                  _primaryText,
                                  fontSize:
                                  14,
                                  fontWeight:
                                  FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height:
                          10,
                        ),
                        Text(
                          faq.answer,
                          style:
                          TextStyle(
                            color:
                            _secondaryText,
                            fontSize:
                            12.5,
                            height:
                            1.55,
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
    );
  }

  // =========================================================
  // UNIVERSITIES
  // =========================================================

  Widget _buildUniversities() {
    final displayUniversities =
    [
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
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'OUR PARTNER UNIVERSITIES',
              title:
              'We collaborate with internationally recognized universities',
            ),
            const SizedBox(
              height:
              20,
            ),
            SizedBox(
              height:
              128,
              child:
              ListView.separated(
                controller:
                _universityController,
                scrollDirection:
                Axis.horizontal,
                physics:
                const NeverScrollableScrollPhysics(),
                itemCount:
                displayUniversities
                    .length,
                separatorBuilder:
                    (
                    _,
                    __,
                    ) =>
                const SizedBox(
                  width:
                  14,
                ),
                itemBuilder:
                    (
                    context,
                    index,
                    ) {
                  final university =
                  displayUniversities[
                  index];

                  return Container(
                    width:
                    170,
                    padding:
                    const EdgeInsets.all(
                      14,
                    ),
                    decoration:
                    BoxDecoration(
                      color:
                      Colors.white
                          .withOpacity(
                        .96,
                      ),
                      borderRadius:
                      BorderRadius.circular(
                        18,
                      ),
                      border:
                      Border.all(
                        color:
                        neonBlue
                            .withOpacity(
                          .18,
                        ),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                          neonBlue
                              .withOpacity(
                            .08,
                          ),
                          blurRadius:
                          20,
                        ),
                      ],
                    ),
                    child:
                    Column(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,
                      children: [
                        Expanded(
                          child:
                          _networkImage(
                            university
                                .image,
                            fit:
                            BoxFit.contain,
                            radius:
                            BorderRadius
                                .zero,
                          ),
                        ),
                        const SizedBox(
                          height:
                          8,
                        ),
                        Text(
                          university
                              .name,
                          textAlign:
                          TextAlign
                              .center,
                          maxLines:
                          2,
                          overflow:
                          TextOverflow
                              .ellipsis,
                          style:
                          const TextStyle(
                            color:
                            Color(
                              0xFF12335A,
                            ),
                            fontSize:
                            10.5,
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

  // =========================================================
  // CONTACT
  // =========================================================

  Widget _buildContact() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'GET IN TOUCH',
              title:
              'Have questions about studying in france ?',
              description:
              'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan. Our experienced consultants are ready to help you study in France, choose the right university, scholarship, and visa pathway.',
            ),
            const SizedBox(
              height:
              18,
            ),
            ElevatedButton.icon(
              onPressed:
              _contactUs,
              style:
              ElevatedButton
                  .styleFrom(
                backgroundColor:
                neonPurple,
                foregroundColor:
                Colors.white,
                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal:
                  20,
                  vertical:
                  14,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    30,
                  ),
                ),
              ),
              icon:
              const Icon(
                Icons
                    .chat_bubble_rounded,
                size:
                18,
              ),
              label:
              const Text(
                'Contact Us ↗',
                style:
                TextStyle(
                  fontWeight:
                  FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // OFFICE MAPS
  // =========================================================

  Widget _buildOfficeMaps() {
    const offices = [
      'Block R 3 Phase 2 Johar Town, Lahore, Pakistan',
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
      child:
      _sectionCard(
        child:
        Column(
          crossAxisAlignment:
          CrossAxisAlignment
              .start,
          children: [
            _sectionHeader(
              eyebrow:
              'OUR OFFICES',
              title:
              'Lahore · Islamabad · Minchinabad',
              description:
              'Three office locations.',
            ),
            const SizedBox(
              height:
              18,
            ),
            ...offices.map(
                  (
                  address,
                  ) =>
                  Padding(
                    padding:
                    const EdgeInsets.only(
                      bottom:
                      12,
                    ),
                    child:
                    Container(
                      padding:
                      const EdgeInsets.all(
                        15,
                      ),
                      decoration:
                      BoxDecoration(
                        color:
                        _softSurface,
                        borderRadius:
                        BorderRadius.circular(
                          16,
                        ),
                        border:
                        Border.all(
                          color:
                          _borderColor,
                        ),
                      ),
                      child:
                      Row(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Icon(
                            Icons
                                .location_on_rounded,
                            color:
                            neonBlue,
                            size:
                            22,
                          ),
                          const SizedBox(
                            width:
                            10,
                          ),
                          Expanded(
                            child:
                            Text(
                              address,
                              style:
                              TextStyle(
                                color:
                                _secondaryText,
                                fontSize:
                                13,
                                height:
                                1.55,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width:
                            10,
                          ),
                          OutlinedButton(
                            onPressed:
                                () =>
                                _openMap(
                                  address,
                                ),
                            style:
                            OutlinedButton
                                .styleFrom(
                              foregroundColor:
                              neonBlue,
                              side:
                              BorderSide(
                                color:
                                neonBlue
                                    .withOpacity(
                                  .4,
                                ),
                              ),
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                  20,
                                ),
                              ),
                            ),
                            child:
                            const Text(
                              'Maps ↗',
                            ),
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

  // =========================================================
  // FOOTER
  // =========================================================

  Widget _buildFooter() {
    return Container(
      width:
      double.infinity,
      padding:
      const EdgeInsets.fromLTRB(
        18,
        32,
        18,
        34,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? const Color(
          0xFF030611,
        )
            : const Color(
          0xFFEAF2FA,
        ),
        border:
        Border(
          top:
          BorderSide(
            color:
            neonPurple.withOpacity(
              .16,
            ),
          ),
        ),
      ),
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          ShaderMask(
            shaderCallback:
                (bounds) =>
                const LinearGradient(
                  colors: [
                    neonBlue,
                    neonPurple,
                  ],
                ).createShader(
                  bounds,
                ),
            child:
            const Text(
              'ScholarshipHive\nEdutancy',
              style:
              TextStyle(
                color:
                Colors.white,
                fontSize:
                30,
                fontWeight:
                FontWeight.w800,
                height:
                1.05,
              ),
            ),
          ),
          const SizedBox(
            height:
            14,
          ),
          Text(
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway. Contact us today to start your journey.',
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              13,
              height:
              1.65,
            ),
          ),
          const SizedBox(
            height:
            16,
          ),
          Row(
            children: [
              const Icon(
                Icons.phone_rounded,
                color:
                neonBlue,
                size:
                18,
              ),
              const SizedBox(
                width:
                8,
              ),
              Text(
                '+92 3111101421',
                style:
                TextStyle(
                  color:
                  _primaryText,
                  fontSize:
                  13,
                  fontWeight:
                  FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(
      BuildContext context) {
    return ValueListenableBuilder<
        ThemeMode>(
      valueListenable:
      ThemeController.themeMode,
      builder:
          (
          context,
          themeMode,
          child,
          ) {
        final bool isDark =
            themeMode ==
                ThemeMode.dark;

        final Color
        currentBackground =
        isDark
            ? darkBackground
            : const Color(
          0xFFF4F9FF,
        );

        final Color
        currentAppBar =
        isDark
            ? darkBackground
            : const Color(
          0xFFF4F9FF,
        );

        final Color
        currentTitleColor =
        isDark
            ? textWhite
            : const Color(
          0xFF12335A,
        );

        final Color
        currentFabForeground =
        isDark
            ? darkBackground
            : Colors.white;

        return Scaffold(
          backgroundColor:
          currentBackground,

          drawer:
          const AppDrawer(
            currentPage:
            'Study in France',
          ),

          appBar:
          AppBar(
            backgroundColor:
            currentAppBar,
            elevation:
            0,

            title:
            Text(
              'Study in France',
              style:
              TextStyle(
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
                tooltip:
                isDark
                    ? 'Switch to Light Mode'
                    : 'Switch to Dark Mode',
                icon:
                Icon(
                  isDark
                      ? Icons
                      .light_mode_rounded
                      : Icons
                      .dark_mode_rounded,
                  color:
                  isDark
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
                  Icons
                      .call_rounded,
                  color:
                  neonBlue,
                ),
              ),

              IconButton(
                onPressed:
                _contactUs,
                tooltip:
                'Contact Us',
                icon:
                const Icon(
                  Icons
                      .chat_rounded,
                  color:
                  neonPurple,
                ),
              ),
            ],
          ),

          floatingActionButton:
          FloatingActionButton
              .extended(
            onPressed:
            _callAgent,
            backgroundColor:
            neonBlue,
            foregroundColor:
            currentFabForeground,
            icon:
            const Icon(
              Icons
                  .call_rounded,
            ),
            label:
            const Text(
              'Call Agent',
              style:
              TextStyle(
                fontWeight:
                FontWeight.w800,
              ),
            ),
          ),

          body:
          _NeonBackground(
            isDark:
            isDark,

            child:
            SafeArea(
              top:
              false,

              child:
              SingleChildScrollView(
                physics:
                const BouncingScrollPhysics(),

                child:
                Column(
                  children: [
                    _buildHero(),

                    _buildWhyFrance(),

                    _buildStudyOptions(),

                    _buildFrancePackage(),

                    _buildFinancialRequirement(),

                    _buildApplicationProcess(),

                    _buildFaq(),

                    _buildUniversities(),

                    _buildContact(),

                    _buildOfficeMaps(),

                    _buildFooter(),

                    const SizedBox(
                      height:
                      92,
                    ),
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

// =============================================================
// MODELS
// =============================================================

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

class _StudyOption {
  final IconData icon;
  final String eyebrow;
  final String title;
  final String description;

  const _StudyOption({
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.description,
  });
}

class _ProcessItem {
  final IconData icon;
  final String title;
  final String description;

  const _ProcessItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _FaqItem {
  final String question;
  final String answer;

  const _FaqItem({
    required this.question,
    required this.answer,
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

// =============================================================
// NEON BACKGROUND
// =============================================================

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
      vsync:
      this,
      duration:
      const Duration(
        seconds:
        12,
      ),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(
      BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child:
          AnimatedBuilder(
            animation:
            _controller,
            builder:
                (
                context,
                child,
                ) {
              return CustomPaint(
                painter:
                _NeonPainter(
                  _controller
                      .value,
                  isDark:
                  widget.isDark,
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
                Alignment.topCenter,
                end:
                Alignment.bottomCenter,
                colors: [
                  widget.isDark
                      ? const Color(
                    0xFF050816,
                  ).withOpacity(
                    .84,
                  )
                      : const Color(
                    0xFFF4F9FF,
                  ).withOpacity(
                    .94,
                  ),
                  widget.isDark
                      ? const Color(
                    0xFF050816,
                  ).withOpacity(
                    .96,
                  )
                      : const Color(
                    0xFFF4F9FF,
                  ).withOpacity(
                    .98,
                  ),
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

// =============================================================
// NEON PAINTER
// =============================================================

class _NeonPainter
    extends CustomPainter {
  static const Color neonBlue =
  Color(0xFF00E5FF);

  static const Color neonPurple =
  Color(0xFF8B5CF6);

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
    final random =
    math.Random(
      42,
    );

    final Paint dotPaint =
    Paint()
      ..style =
          PaintingStyle.fill;

    final double glow1X =
        size.width *
            (.18 +
                .035 *
                    math.sin(
                      progress *
                          math.pi *
                          2,
                    ));

    final double glow1Y =
        size.height *
            (.20 +
                .045 *
                    math.cos(
                      progress *
                          math.pi *
                          2,
                    ));

    final Paint glowPaint =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          neonBlue
              .withOpacity(
            isDark
                ? .10
                : .035,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center:
          Offset(
            glow1X,
            glow1Y,
          ),
          radius:
          220,
        ),
      );

    canvas.drawCircle(
      Offset(
        glow1X,
        glow1Y,
      ),
      220,
      glowPaint,
    );

    final double glow2X =
        size.width *
            (.82 +
                .035 *
                    math.cos(
                      progress *
                          math.pi *
                          2,
                    ));

    final double glow2Y =
        size.height *
            (.76 +
                .045 *
                    math.sin(
                      progress *
                          math.pi *
                          2,
                    ));

    final Paint glowPaint2 =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          neonPurple
              .withOpacity(
            isDark
                ? .08
                : .03,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center:
          Offset(
            glow2X,
            glow2Y,
          ),
          radius:
          260,
        ),
      );

    canvas.drawCircle(
      Offset(
        glow2X,
        glow2Y,
      ),
      260,
      glowPaint2,
    );

    if (isDark) {
      for (int i = 0;
      i < 55;
      i++) {
        final double baseX =
            random.nextDouble() *
                size.width;

        final double baseY =
            random.nextDouble() *
                size.height;

        final double move =
            math.sin(
              progress *
                  math.pi *
                  2 +
                  i,
            ) *
                10;

        dotPaint.color =
            neonBlue
                .withOpacity(
              .035,
            );

        canvas.drawCircle(
          Offset(
            baseX,
            baseY +
                move,
          ),
          random
              .nextDouble() *
              1.5 +
              .3,
          dotPaint,
        );
      }
    }

    final gridPaint =
    Paint()
      ..color =
      isDark
          ? neonBlue
          .withOpacity(
        .018,
      )
          : neonBlue
          .withOpacity(
        .012,
      )
      ..strokeWidth =
      1;

    const double gridSize =
    45;

    for (double x = 0;
    x < size.width;
    x += gridSize) {
      canvas.drawLine(
        Offset(
          x,
          0,
        ),
        Offset(
          x,
          size.height,
        ),
        gridPaint,
      );
    }

    for (double y = 0;
    y < size.height;
    y += gridSize) {
      canvas.drawLine(
        Offset(
          0,
          y,
        ),
        Offset(
          size.width,
          y,
        ),
        gridPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter
      oldDelegate,
      ) {
    return oldDelegate
        .progress !=
        progress ||
        oldDelegate.isDark !=
            isDark;
  }
}