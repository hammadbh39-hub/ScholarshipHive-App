import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInCzechRepublicScreen extends StatefulWidget {
  const StudyInCzechRepublicScreen({super.key});

  @override
  State<StudyInCzechRepublicScreen> createState() =>
      _StudyInCzechRepublicScreenState();
}

class _StudyInCzechRepublicScreenState
    extends State<StudyInCzechRepublicScreen> {
  // =========================================================
  // COLORS
  // =========================================================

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
          : const Color(
        0xFF12335A,
      );

  Color get _secondaryText =>
      _isDark
          ? mutedText
          : const Color(
        0xFF4F6480,
      );

  Color get _softSurface =>
      _isDark
          ? Colors.white
          .withOpacity(.025)
          : const Color(
        0xFFF7FBFF,
      );

  Color get _borderColor =>
      _isDark
          ? Colors.white
          .withOpacity(.08)
          : const Color(
        0xFFD9EAF7,
      );

  // =========================================================
  // UNIVERSITY SLIDER
  // =========================================================

  final ScrollController
  _universityController =
  ScrollController();

  Timer? _universityTimer;

  // =========================================================
  // WHY CZECH REPUBLIC
  // =========================================================

  final List<_AdvantageItem>
  _advantages = const [
    _AdvantageItem(
      icon:
      Icons.payments_rounded,
      title:
      'Low-Cost Public Universities',
      description:
      'Application fees of just €20–€100, with several universities charging no fee at all.',
    ),
    _AdvantageItem(
      icon:
      Icons.home_work_rounded,
      title:
      'Affordable Dormitories',
      description:
      'University dormitory rooms can start from around €80 a month and are often furnished and shared.',
    ),
    _AdvantageItem(
      icon:
      Icons.description_rounded,
      title:
      'Type D Study Visa',
      description:
      'A defined long-term study visa route through the Czech Embassy in Islamabad.',
    ),
    _AdvantageItem(
      icon:
      Icons.family_restroom_rounded,
      title:
      'Family Reunification',
      description:
      'Spouse and children may become eligible to join after two years of residence.',
    ),
  ];

  // =========================================================
  // PROCESS
  // =========================================================

  final List<_ProcessSection>
  _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow:
      'ADMISSION & REQUIRED DOCUMENTS',
      title:
      'Admission & Required Documents',
      description:
      'A complete, attested document set is the foundation of every Czech university application.',
      items: [
        _ProcessItem(
          icon:
          Icons.badge_rounded,
          title:
          'Required Documents',
          description:
          'Valid passport\n'
              'Passport photos\n'
              'Attested academic documents\n'
              'Health / travel insurance\n'
              'English proof, if required\n'
              'Accommodation proof\n'
              'Financial proof\n'
              'Visa application form',
        ),
        _ProcessItem(
          icon:
          Icons.fact_check_rounded,
          title:
          'Before You Apply',
          description:
          'Make sure every academic document is attested and every photo and form meets embassy requirements before submission. Incomplete files can cause delays during admission and visa processing.',
        ),
      ],
    ),

    _ProcessSection(
      number: '2',
      eyebrow:
      'UNIVERSITY APPLICATION',
      title:
      'University Application',
      description:
      'Applications go to public universities, which review documents before issuing an admission letter.',
      items: [
        _ProcessItem(
          icon:
          Icons.send_rounded,
          title:
          'Application Details',
          description:
          'Application fee: €20–€100\n'
              'Some universities charge no fee at all\n'
              'Fees are non-refundable\n'
              'Maximum 2 programs per university',
        ),
        _ProcessItem(
          icon:
          Icons.school_rounded,
          title:
          'Review & Admission',
          description:
          'University reviews all submitted documents and issues the admission letter after successful review.',
        ),
      ],
    ),

    _ProcessSection(
      number: '3',
      eyebrow:
      'FINANCIAL REQUIREMENTS',
      title:
      'Financial Requirements',
      description:
      'Proof of funds is required to support both the university application and the visa file.',
      items: [
        _ProcessItem(
          icon:
          Icons.account_balance_wallet_rounded,
          title:
          '20 Lac – 25 Lac',
          description:
          'Applicants should be able to show funds within this range to satisfy university and embassy financial requirements.',
        ),
      ],
    ),

    _ProcessSection(
      number: '4',
      eyebrow:
      'STUDENT VISA',
      title:
      'Student Visa',
      description:
      'The Type D long-term study visa is applied for at the Czech Embassy in Islamabad.',
      items: [
        _ProcessItem(
          icon:
          Icons.location_city_rounded,
          title:
          'Apply at Czech Embassy, Islamabad',
          description:
          'The Czech Republic student visa route is processed through the Czech Embassy in Islamabad.',
        ),
        _ProcessItem(
          icon:
          Icons.payments_rounded,
          title:
          'Visa Fee — Approx. €100',
          description:
          'The source page lists an approximate visa fee of €100.',
        ),
        _ProcessItem(
          icon:
          Icons.timer_rounded,
          title:
          'Processing Time: 60–90 Days',
          description:
          'Maximum 120 days. Processing includes biometrics and interview.',
        ),
      ],
    ),

    _ProcessSection(
      number: '5',
      eyebrow:
      'AFTER VISA APPROVAL',
      title:
      'After Visa Approval',
      description:
      'Four steps stand between an approved visa and your flight to the Czech Republic.',
      items: [
        _ProcessItem(
          icon:
          Icons.flight_takeoff_rounded,
          title:
          'Book Flight',
          description:
          'Book your flight after your visa is approved.',
        ),
        _ProcessItem(
          icon:
          Icons.home_rounded,
          title:
          'Confirm Accommodation',
          description:
          'Make sure your accommodation is confirmed and suitable for your visa/residence requirements.',
        ),
        _ProcessItem(
          icon:
          Icons.health_and_safety_rounded,
          title:
          'Valid Travel Insurance',
          description:
          'Carry valid travel insurance required for the travel and residence process.',
        ),
        _ProcessItem(
          icon:
          Icons.flight_rounded,
          title:
          'Travel Within Visa Validity',
          description:
          'Travel to the Czech Republic within the validity period of your approved visa.',
        ),
      ],
    ),

    _ProcessSection(
      number: '6',
      eyebrow:
      'AFTER ARRIVAL',
      title:
      'After Arrival',
      description:
      'Complete the essential formalities once you land in the Czech Republic.',
      items: [
        _ProcessItem(
          icon:
          Icons.badge_outlined,
          title:
          'Register With Foreign Police',
          description:
          'Registration must be completed within 30 days.',
        ),
        _ProcessItem(
          icon:
          Icons.assignment_ind_rounded,
          title:
          'Residence Permit',
          description:
          'Required for studies lasting over 1 year.',
        ),
        _ProcessItem(
          icon:
          Icons.school_rounded,
          title:
          'University Enrollment',
          description:
          'Complete your university enrollment process.',
        ),
        _ProcessItem(
          icon:
          Icons.credit_card_rounded,
          title:
          'Collect Student ID',
          description:
          'Collect your student identification after enrollment.',
        ),
      ],
    ),

    _ProcessSection(
      number: '7',
      eyebrow:
      'ACCOMMODATION',
      title:
      'Accommodation',
      description:
      'Choose between university dormitories and private rentals. Proof of accommodation is mandatory for your visa and residence permit.',
      items: [
        _ProcessItem(
          icon:
          Icons.apartment_rounded,
          title:
          'University Dormitory',
          description:
          '€80–€150 / month\n'
              'Shared rooms\n'
              'Furnished\n'
              'Early booking recommended',
        ),
        _ProcessItem(
          icon:
          Icons.home_work_rounded,
          title:
          'Private Rental',
          description:
          '€290–€620 / month\n'
              'Deposit required\n'
              'Proof of accommodation required',
        ),
        _ProcessItem(
          icon:
          Icons.verified_rounded,
          title:
          'Proof of Accommodation Is Mandatory',
          description:
          'Required for visa / residence permit.',
        ),
      ],
    ),

    _ProcessSection(
      number: '8',
      eyebrow:
      'DEPENDENTS',
      title:
      'Family Reunification',
      description:
      'Spouse and children can join you through family reunification after two years, via a separate application through the Czech Embassy.',
      items: [
        _ProcessItem(
          icon:
          Icons.favorite_rounded,
          title:
          'Eligible Family Members',
          description:
          'Spouse\n'
              'Children',
        ),
        _ProcessItem(
          icon:
          Icons.folder_special_rounded,
          title:
          'Required Documents',
          description:
          'Birth certificate\n'
              'Marriage certificate\n'
              'Family Registration Certificate (FRC)\n'
              'Financial proof\n'
              'Other supporting documents, if applicable',
        ),
        _ProcessItem(
          icon:
          Icons.account_balance_rounded,
          title:
          'Separate Application',
          description:
          'A separate application is required through the Czech Embassy.',
        ),
      ],
    ),

    _ProcessSection(
      number: '9',
      eyebrow:
      'PROGRAM FEE RANGE',
      title:
      'Program Fee Range',
      description:
      'Tuition fees at Czech public universities across Bachelor’s and Master’s programs.',
      items: [
        _ProcessItem(
          icon:
          Icons.school_rounded,
          title:
          'Bachelor’s Degree',
          description:
          'Duration: 3–4 Years\n'
              'Tuition Fee: €2,000–€4,500 per year',
        ),
        _ProcessItem(
          icon:
          Icons.menu_book_rounded,
          title:
          'Master’s Degree',
          description:
          'Duration: 1.5–2 Years\n'
              'Tuition Fee: €2,000–€4,500 per year',
        ),
      ],
    ),
  ];

  // =========================================================
  // MAJORS
  // =========================================================

  final List<_MajorItem>
  _majors = const [
    _MajorItem(
      icon:
      Icons.engineering_rounded,
      title:
      'Engineering',
    ),
    _MajorItem(
      icon:
      Icons.computer_rounded,
      title:
      'Information Technology',
    ),
    _MajorItem(
      icon:
      Icons.business_center_rounded,
      title:
      'Management',
    ),
    _MajorItem(
      icon:
      Icons.biotech_rounded,
      title:
      'Biology',
    ),
    _MajorItem(
      icon:
      Icons.science_rounded,
      title:
      'Chemistry',
    ),
    _MajorItem(
      icon:
      Icons.bolt_rounded,
      title:
      'Physics',
    ),
    _MajorItem(
      icon:
      Icons.calculate_rounded,
      title:
      'Mathematics',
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
      name:
      'MIT',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    ),
    _UniversityLogo(
      name:
      'University of Oxford',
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
            milliseconds:
            35,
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
    _universityController
        .dispose();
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
        LaunchMode
            .externalApplication,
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
  // IMAGE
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
      child:
      Image.network(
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
              color:
              _cardColor,
              borderRadius:
              borderRadius,
              border:
              Border.all(
                color:
                neonBlue
                    .withOpacity(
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
      CrossAxisAlignment
          .start,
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
                    neonBlue
                        .withOpacity(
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
                    'COMPLETE STUDENT VISA PROCESS',
                    style:
                    TextStyle(
                      color:
                      neonBlue,
                      fontSize:
                      11,
                      fontWeight:
                      FontWeight.w800,
                      letterSpacing:
                      1.6,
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
                  'Study In\n'
                      'Czech Republic',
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
                'Study in Czech Republic with ScholarshipHive Edutancy and explore affordable universities, quality education, scholarships, and student visa guidance for international students.',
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
                14,
              ),
              Text(
                'At ScholarshipHive Edutancy, we guide you through every stage of the process so you can focus on your studies in Europe.',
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
                    '€100 approx. visa fee',
                    'Type D long-term study visa',
                  ),
                  _miniInfo(
                    '60–90 days',
                    'Visa processing time',
                  ),
                  _miniInfo(
                    '20–25 Lac',
                    'Financial proof',
                  ),
                  _miniInfo(
                    '€2K–€4.5K',
                    'Tuition / year',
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
                neonBlue
                    .withOpacity(
                  .35,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color:
                  neonBlue
                      .withOpacity(
                    .16,
                  ),
                  blurRadius:
                  30,
                  spreadRadius:
                  2,
                ),
                BoxShadow(
                  color:
                  neonPurple
                      .withOpacity(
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
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/czech-scaled.jpg',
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
      210,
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
              FontWeight.w800,
              fontSize:
              13,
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
  // ADVANTAGES
  // =========================================================

  Widget _buildAdvantages() {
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
              'WHY CHOOSE CZECH REPUBLIC',
              title:
              'A straightforward path into European education',
              description:
              'Affordable public university tuition, low-cost dormitory living, and a defined visa route through the Czech Embassy in Islamabad.',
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
  // PROCESS SECTION
  // =========================================================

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
      child:
      _sectionCard(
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
                  52,
                  height:
                  52,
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
                    boxShadow: [
                      BoxShadow(
                        color:
                        neonBlue
                            .withOpacity(
                          .2,
                        ),
                        blurRadius:
                        18,
                      ),
                    ],
                  ),
                  child:
                  Text(
                    section
                        .number,
                    style:
                    const TextStyle(
                      color:
                      darkBackground,
                      fontWeight:
                      FontWeight.w900,
                      fontSize:
                      18,
                    ),
                  ),
                ),
                const SizedBox(
                  width:
                  14,
                ),
                Expanded(
                  child:
                  _sectionHeader(
                    eyebrow:
                    section
                        .eyebrow,
                    title:
                    section.title,
                    description:
                    section
                        .description,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height:
              20,
            ),
            ...List.generate(
              section.items.length,
                  (
                  itemIndex,
                  ) {
                return Padding(
                  padding:
                  EdgeInsets.only(
                    bottom:
                    itemIndex ==
                        section
                            .items
                            .length -
                            1
                        ? 0
                        : 12,
                  ),
                  child:
                  _processCard(
                    section
                        .items[
                    itemIndex],
                    accentIndex:
                    index +
                        itemIndex,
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
      _ProcessItem item, {
        required int accentIndex,
      }) {
    final accent =
    accentIndex.isEven
        ? neonBlue
        : neonPurple;

    return Container(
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
          accent.withOpacity(
            .17,
          ),
        ),
      ),
      child:
      Row(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Container(
            width:
            42,
            height:
            42,
            decoration:
            BoxDecoration(
              color:
              accent.withOpacity(
                .08,
              ),
              borderRadius:
              BorderRadius.circular(
                12,
              ),
              border:
              Border.all(
                color:
                accent.withOpacity(
                  .22,
                ),
              ),
            ),
            child:
            Icon(
              item.icon,
              color:
              accent,
              size:
              21,
            ),
          ),
          const SizedBox(
            width:
            13,
          ),
          Expanded(
            child:
            Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  item.title,
                  style:
                  TextStyle(
                    color:
                    _primaryText,
                    fontSize:
                    15,
                    fontWeight:
                    FontWeight.w800,
                    height:
                    1.35,
                  ),
                ),
                const SizedBox(
                  height:
                  6,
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
                    1.65,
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
  // MAJORS
  // =========================================================

  Widget _buildMajors() {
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
              'MAJORS AVAILABLE',
              title:
              'Choose Your Field',
              description:
              'The Czech Republic page highlights these major areas for students.',
            ),
            const SizedBox(
              height:
              20,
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
                    ? 3
                    : 2;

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
                  _majors
                      .map(
                        (
                        major,
                        ) =>
                        SizedBox(
                          width:
                          width,
                          child:
                          Container(
                            padding:
                            const EdgeInsets
                                .all(
                              15,
                            ),
                            decoration:
                            BoxDecoration(
                              color:
                              _softSurface,
                              borderRadius:
                              BorderRadius
                                  .circular(
                                16,
                              ),
                              border:
                              Border
                                  .all(
                                color:
                                neonPurple
                                    .withOpacity(
                                  .16,
                                ),
                              ),
                            ),
                            child:
                            Column(
                              children: [
                                Icon(
                                  major
                                      .icon,
                                  color:
                                  neonPurple,
                                  size:
                                  26,
                                ),
                                const SizedBox(
                                  height:
                                  8,
                                ),
                                Text(
                                  major
                                      .title,
                                  textAlign:
                                  TextAlign
                                      .center,
                                  style:
                                  TextStyle(
                                    color:
                                    _primaryText,
                                    fontSize:
                                    12,
                                    fontWeight:
                                    FontWeight
                                        .w700,
                                  ),
                                ),
                              ],
                            ),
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

  // =========================================================
  // PARTNER UNIVERSITIES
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
                            BoxFit
                                .contain,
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
  // REMEMBER
  // =========================================================

  Widget _buildRemember() {
    const tips = [
      'Keep attested copies of every document',
      'Apply within the maximum 2 programs per university',
      'Budget for both dormitory and private rental options',
      'Register with Foreign Police within 30 days of arrival',
      'Family reunification is only possible after 2 years',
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
              'IMPORTANT REMINDERS',
              title:
              'Keep these points in mind',
            ),
            const SizedBox(
              height:
              18,
            ),
            ...tips.map(
                  (
                  tip,
                  ) =>
                  Padding(
                    padding:
                    const EdgeInsets.only(
                      bottom:
                      12,
                    ),
                    child:
                    Container(
                      width:
                      double.infinity,
                      padding:
                      const EdgeInsets.all(
                        14,
                      ),
                      decoration:
                      BoxDecoration(
                        color:
                        _softSurface,
                        borderRadius:
                        BorderRadius.circular(
                          15,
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
                      Row(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          const Icon(
                            Icons
                                .check_circle_rounded,
                            color:
                            neonBlue,
                            size:
                            20,
                          ),
                          const SizedBox(
                            width:
                            10,
                          ),
                          Expanded(
                            child:
                            Text(
                              tip,
                              style:
                              TextStyle(
                                color:
                                _secondaryText,
                                fontSize:
                                13,
                                height:
                                1.5,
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
              'Have questions about studying in the Czech Republic?',
              description:
              'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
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
                  FontWeight
                      .w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // OFFICES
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
            neonPurple
                .withOpacity(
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
            'Study in Czech Republic',
          ),

          appBar:
          AppBar(
            backgroundColor:
            currentAppBar,
            elevation:
            0,

            title:
            Text(
              'Study in Czech Republic',
              style:
              TextStyle(
                color:
                currentTitleColor,
                fontWeight:
                FontWeight.w800,
                fontSize:
                16,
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

                    _buildAdvantages(),

                    ...List.generate(
                      _processSections
                          .length,
                          (
                          index,
                          ) =>
                          _buildProcessSection(
                            _processSections[
                            index],
                            index,
                          ),
                    ),

                    _buildMajors(),

                    _buildRemember(),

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
  final String title;
  final String description;

  const _ProcessItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _MajorItem {
  final IconData icon;
  final String title;

  const _MajorItem({
    required this.icon,
    required this.title,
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
                Alignment
                    .topCenter,
                end:
                Alignment
                    .bottomCenter,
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
    math.Random(42);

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