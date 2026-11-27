import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

// =========================================================
// COLORS
// =========================================================

const Color _neonBlue = Color(0xFF00E5FF);
const Color _neonPurple = Color(0xFF8B5CF6);

const Color _darkBackground = Color(0xFF050816);
const Color _darkCard = Color(0xFF0D1326);
const Color _darkSecondary = Color(0xFFB9C7DE);
const Color _darkWhite = Color(0xFFF7FBFF);

const Color _lightBackground = Color(0xFFF4F8FC);
const Color _lightCard = Color(0xFFFFFFFF);
const Color _lightSecondary = Color(0xFF5D6B82);
const Color _lightText = Color(0xFF12213A);

// =========================================================
// SCREEN
// =========================================================

class StudyInSwedenScreen extends StatefulWidget {
  const StudyInSwedenScreen({super.key});

  @override
  State<StudyInSwedenScreen> createState() =>
      _StudyInSwedenScreenState();
}

class _StudyInSwedenScreenState
    extends State<StudyInSwedenScreen> {
  // =========================================================
  // CONTACT LINKS
  // =========================================================

  static const String _whatsappChannel =
      'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

  static const String _instagram =
      'https://www.instagram.com/scholarshiphiveedutancy/';

  static const String _facebook =
      'https://www.facebook.com/AbdulWahabTBO/';

  static const String _phone =
      '+923111101421';

  // =========================================================
  // OFFICE ADDRESSES
  // =========================================================

  static const String _lahoreAddress =
      '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan';

  static const String _islamabadAddress =
      '2- P3CF+4CM Islamabad, Pakistan';

  static const String _minchinabadAddress =
      '5H68+WMC Minchinabad, Pakistan';

  // =========================================================
  // THEME HELPERS
  // =========================================================

  bool get _isDark =>
      ThemeController.themeMode.value ==
          ThemeMode.dark;

  Color get _cardColor =>
      _isDark
          ? _darkCard
          : _lightCard;

  Color get _primaryText =>
      _isDark
          ? _darkWhite
          : _lightText;

  Color get _secondaryText =>
      _isDark
          ? _darkSecondary
          : _lightSecondary;

  // =========================================================
  // URL LAUNCH
  // =========================================================

  Future<void> _launch(Uri uri) async {
    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // CONTACT
  // =========================================================

  Future<void> _contactUs() async {
    await _launch(
      Uri.parse(_whatsappChannel),
    );
  }

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> _callAgent() async {
    await _launch(
      Uri.parse('tel:$_phone'),
    );
  }

  // =========================================================
  // MAP
  // =========================================================

  Future<void> _openMap(
      String address,
      ) async {
    final encoded =
    Uri.encodeComponent(address);

    await _launch(
      Uri.parse(
        'https://www.google.com/maps/search/?api=1&query=$encoded',
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable:
      ThemeController.themeMode,
      builder:
          (context, mode, _) {
        final isDark =
            mode == ThemeMode.dark;

        return Scaffold(
          backgroundColor:
          isDark
              ? _darkBackground
              : _lightBackground,

          drawer: AppDrawer(
            currentPage:
            'Study in Sweden',
          ),

          appBar: AppBar(
            elevation: 0,
            backgroundColor:
            isDark
                ? _darkBackground
                : _lightBackground,
            foregroundColor:
            isDark
                ? _darkWhite
                : _lightText,
            titleSpacing: 8,
            title: const Text(
              'Study in Sweden',
              style: TextStyle(
                fontWeight:
                FontWeight.w800,
                letterSpacing: .2,
              ),
            ),
            actions: [
              IconButton(
                tooltip:
                isDark
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                onPressed:
                ThemeController
                    .toggleTheme,
                icon: Icon(
                  isDark
                      ? Icons
                      .light_mode_rounded
                      : Icons
                      .dark_mode_rounded,
                  color:
                  _neonBlue,
                ),
              ),
              IconButton(
                tooltip:
                'Call Agent',
                onPressed:
                _callAgent,
                icon:
                const Icon(
                  Icons.call_rounded,
                  color:
                  _neonPurple,
                ),
              ),
              IconButton(
                tooltip:
                'WhatsApp',
                onPressed:
                _contactUs,
                icon:
                const Icon(
                  Icons.chat_rounded,
                  color:
                  _neonBlue,
                ),
              ),
              const SizedBox(
                width: 5,
              ),
            ],
          ),

          floatingActionButton:
          FloatingActionButton.extended(
            onPressed:
            _callAgent,
            backgroundColor:
            _neonPurple,
            foregroundColor:
            Colors.white,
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

          body: Stack(
            children: [
              const Positioned.fill(
                child:
                IgnorePointer(
                  child:
                  _NeonBackground(),
                ),
              ),

              SafeArea(
                top: false,
                child:
                SingleChildScrollView(
                  physics:
                  const BouncingScrollPhysics(),
                  padding:
                  const EdgeInsets.only(
                    bottom: 32,
                  ),
                  child:
                  Column(
                    children: [
                      _buildHero(),
                      _buildWhySweden(),
                      _buildPrograms(),
                      _buildRequirements(),
                      _buildCosts(),
                      _buildFinancialRequirements(),
                      _buildProcess(),
                      _buildEverythingYouNeed(),
                      _buildFaq(),
                      _buildCta(),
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
      },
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
        20,
        18,
        34,
      ),
      child:
      LayoutBuilder(
        builder:
            (context, constraints) {
          final wide =
              constraints.maxWidth >=
                  820;

          final intro =
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _eyebrow(
                'INTERNATIONAL STUDENTS',
              ),

              const SizedBox(
                height: 18,
              ),

              ShaderMask(
                shaderCallback:
                    (bounds) {
                  return const LinearGradient(
                    colors: [
                      _neonBlue,
                      _neonPurple,
                    ],
                  ).createShader(
                    bounds,
                  );
                },
                child:
                const Text(
                  'Study in\nSweden\nPlan it right',
                  style:
                  TextStyle(
                    color:
                    Colors.white,
                    fontSize:
                    50,
                    height:
                    .98,
                    letterSpacing:
                    -1.8,
                    fontWeight:
                    FontWeight
                        .w900,
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              Text(
                'Study in Sweden with internationally recognized degrees, English-taught programs, a modern lifestyle, and strong career opportunities at safe and student-friendly universities.',
                style:
                TextStyle(
                  color:
                  _secondaryText,
                  fontSize:
                  15,
                  height:
                  1.72,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              LayoutBuilder(
                builder:
                    (
                    context,
                    buttonConstraints,
                    ) {
                  final stacked =
                      buttonConstraints
                          .maxWidth <
                          480;

                  if (stacked) {
                    return Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .stretch,
                      children: [
                        ElevatedButton
                            .icon(
                          onPressed:
                          _contactUs,
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            _neonBlue,
                            foregroundColor:
                            _darkBackground,
                            elevation:
                            0,
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal:
                              18,
                              vertical:
                              15,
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
                            'Start Your Application ↗',
                            style:
                            TextStyle(
                              fontWeight:
                              FontWeight
                                  .w800,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 11,
                        ),
                        OutlinedButton
                            .icon(
                          onPressed:
                          _contactUs,
                          style:
                          OutlinedButton
                              .styleFrom(
                            foregroundColor:
                            _primaryText,
                            side:
                            BorderSide(
                              color:
                              _neonPurple
                                  .withOpacity(
                                .55,
                              ),
                            ),
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal:
                              18,
                              vertical:
                              15,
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
                                .description_rounded,
                            size:
                            18,
                          ),
                          label:
                          const Text(
                            'View Requirements ↓',
                            style:
                            TextStyle(
                              fontWeight:
                              FontWeight
                                  .w800,
                            ),
                          ),
                        ),
                      ],
                    );
                  }

                  return Wrap(
                    spacing: 11,
                    runSpacing: 11,
                    children: [
                      ElevatedButton
                          .icon(
                        onPressed:
                        _contactUs,
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          _neonBlue,
                          foregroundColor:
                          _darkBackground,
                          elevation:
                          0,
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal:
                            18,
                            vertical:
                            15,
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
                          'Start Your Application ↗',
                          style:
                          TextStyle(
                            fontWeight:
                            FontWeight
                                .w800,
                          ),
                        ),
                      ),
                      OutlinedButton
                          .icon(
                        onPressed:
                        _contactUs,
                        style:
                        OutlinedButton
                            .styleFrom(
                          foregroundColor:
                          _primaryText,
                          side:
                          BorderSide(
                            color:
                            _neonPurple
                                .withOpacity(
                              .55,
                            ),
                          ),
                          padding:
                          const EdgeInsets
                              .symmetric(
                            horizontal:
                            18,
                            vertical:
                            15,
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
                              .description_rounded,
                          size:
                          18,
                        ),
                        label:
                        const Text(
                          'View Requirements ↓',
                          style:
                          TextStyle(
                            fontWeight:
                            FontWeight
                                .w800,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(
                height: 24,
              ),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _miniInfo(
                    'Bachelor & Master',
                    'English-taught study options',
                  ),
                  _miniInfo(
                    'Autumn 2027',
                    'Applications expected from October 2026',
                  ),
                  _miniInfo(
                    '13,350 SEK',
                    'Monthly living expense for main applicant',
                  ),
                ],
              ),
            ],
          );

          final image =
          _glowCard(
            child:
            Padding(
              padding:
              const EdgeInsets
                  .all(
                8,
              ),
              child:
              _networkImage(
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/sweden1.png',
                height:
                wide
                    ? 540
                    : 320,
                fit:
                BoxFit.cover,
                radius:
                BorderRadius.circular(
                  22,
                ),
              ),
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
                  intro,
                ),
                const SizedBox(
                  width: 28,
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
              intro,
              const SizedBox(
                height: 22,
              ),
              image,
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // WHY SWEDEN
  // =========================================================

  Widget _buildWhySweden() {
    final features =
    [
      _FeatureData(
        icon:
        Icons.public_rounded,
        title:
        'Internationally Recognized Degrees',
        description:
        'Earn globally valued Bachelor’s and Master’s degrees from Swedish universities.',
      ),
      _FeatureData(
        icon:
        Icons.translate_rounded,
        title:
        'English-Taught Programs',
        description:
        'Choose from a wide range of programs taught completely in English.',
      ),
      _FeatureData(
        icon:
        Icons.security_rounded,
        title:
        'Safe & Student-Friendly',
        description:
        'Enjoy a secure, welcoming environment designed around modern student life.',
      ),
      _FeatureData(
        icon:
        Icons.family_restroom_rounded,
        title:
        'Family Visa Options',
        description:
        'Eligible students may be able to bring their spouse and children.',
      ),
    ];

    return _sectionShell(
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _sectionHeader(
            eyebrow:
            'WHY STUDY IN SWEDEN',
            title:
            'Why study in Sweden as an international student',
            description:
            'Discover internationally recognized degrees, English-taught programs, modern student life, and a welcoming environment in Sweden.',
          ),

          const SizedBox(
            height: 22,
          ),

          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final cross =
              constraints.maxWidth >=
                  900
                  ? 4
                  : constraints
                  .maxWidth >=
                  580
                  ? 2
                  : 1;

              final width =
                  (constraints
                      .maxWidth -
                      ((cross - 1) *
                          12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children:
                features
                    .map(
                      (
                      item,
                      ) =>
                      SizedBox(
                        width:
                        width,
                        child:
                        _featureCard(
                          item,
                        ),
                      ),
                ).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // PROGRAMS
  // =========================================================

  Widget _buildPrograms() {
    final masterScience =
    [
      'Biology and Zoology',
      'Data Science',
      'Biotechnology and Bioeconomy',
      'Sustainable Engineering',
      'Sustainable Energy',
      'Materials',
      'Construction and Manufacturing Technology',
    ];

    final masterBusiness =
    [
      'Business Intelligence',
      'AI for Bioinformatics',
      'Biomedicine',
      'Food Science and Culinary Arts',
      'Hospitality Management',
      'Sustainable International Business',
      'Marketing and Leadership',
    ];

    final bachelor =
    [
      'Artificial Intelligence Management',
      'International Mechanical Engineering',
    ];

    return _sectionShell(
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _sectionHeader(
            eyebrow:
            'PROGRAM OPTIONS',
            title:
            'Study in Sweden with the right program',
            description:
            'Explore Bachelor’s and Master’s study options across science, business, engineering, technology, and sustainability.',
          ),

          const SizedBox(
            height: 22,
          ),

          _programBlock(
            icon:
            Icons.science_rounded,
            title:
            'Master’s Programmes',
            description:
            masterScience.join(
              ' • ',
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          _programBlock(
            icon:
            Icons.business_center_rounded,
            title:
            'Master’s Programmes',
            description:
            masterBusiness.join(
              ' • ',
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          _programBlock(
            icon:
            Icons.school_rounded,
            title:
            'Bachelor’s Programmes',
            description:
            bachelor.join(
              ' • ',
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // REQUIREMENTS
  // =========================================================

  Widget _buildRequirements() {
    return _sectionShell(
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _sectionHeader(
            eyebrow:
            'ADMISSION REQUIREMENTS',
            title:
            'Sweden study requirements',
            description:
            'Check the academic and English language requirements before applying to study in Sweden.',
          ),

          const SizedBox(
            height: 22,
          ),

          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final cross =
              constraints
                  .maxWidth >=
                  920
                  ? 2
                  : 1;

              final width =
                  (constraints
                      .maxWidth -
                      ((cross - 1) *
                          12)) /
                      cross;

              final cards =
              [
                _RequirementCardData(
                  icon:
                  Icons.school_rounded,
                  title:
                  'Undergraduate Bachelor’s',
                  points:
                  const [
                    'Pre-Medical stream: FSC Pre-Medical with Biology',
                    'Pre-Engineering stream: FSC Pre-Engineering with Mathematics',
                  ],
                  note:
                  'Intermediate students from any stream must have Mathematics as a compulsory subject.',
                ),
                _RequirementCardData(
                  icon:
                  Icons.workspace_premium_rounded,
                  title:
                  'Postgraduate Master’s',
                  points:
                  const [
                    'Minimum 16 years of education',
                    '4-Year Bachelor’s or 2+2 Degree accepted',
                  ],
                  note:
                  'B-Tech Degree is not accepted.',
                ),
                _RequirementCardData(
                  icon:
                  Icons.language_rounded,
                  title:
                  'IELTS Academic',
                  points:
                  const [
                    'Overall band 6.5',
                    'No band below 5.5',
                  ],
                  note:
                  null,
                ),
                _RequirementCardData(
                  icon:
                  Icons.edit_note_rounded,
                  title:
                  'PTE Academic',
                  points:
                  const [
                    'Overall score 62',
                    'Writing score 61',
                  ],
                  note:
                  null,
                ),
                _RequirementCardData(
                  icon:
                  Icons.headphones_rounded,
                  title:
                  'TOEFL iBT',
                  points:
                  const [
                    'Overall score 90',
                    'Writing score 20',
                  ],
                  note:
                  null,
                ),
              ];

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children:
                cards
                    .map(
                      (
                      card,
                      ) =>
                      SizedBox(
                        width:
                        width,
                        child:
                        _requirementCard(
                          card,
                        ),
                      ),
                ).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // COSTS
  // =========================================================

  Widget _buildCosts() {
    return _sectionShell(
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _sectionHeader(
            eyebrow:
            'STUDY COST ESTIMATION',
            title:
            'Cost to study in Sweden',
            description:
            'Understand tuition, application, residence permit, travel, and living costs before you apply.',
          ),

          const SizedBox(
            height: 22,
          ),

          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final stacked =
                  constraints
                      .maxWidth <
                      760;

              final tuition =
              _costCard(
                icon:
                Icons.school_rounded,
                title:
                'Tuition and Application',
                rows:
                const [
                  _RowData(
                    'Application fee',
                    '900 SEK',
                  ),
                  _RowData(
                    'Bachelor’s tuition',
                    '€8,000–€12,000 / year',
                  ),
                  _RowData(
                    'Master’s tuition',
                    '€10,000–€15,000 / year',
                  ),
                ],
              );

              final travel =
              _costCard(
                icon:
                Icons.flight_takeoff_rounded,
                title:
                'Residence Permit and Travel',
                rows:
                const [
                  _RowData(
                    'Residence permit',
                    '≈ PKR 40,000–45,000',
                  ),
                  _RowData(
                    'Flight cost',
                    '≈ PKR 2–3 lac',
                  ),
                  _RowData(
                    'First-year living',
                    '≈ PKR 31–35 lac',
                  ),
                ],
              );

              if (stacked) {
                return Column(
                  children: [
                    tuition,
                    const SizedBox(
                      height: 12,
                    ),
                    travel,
                  ],
                );
              }

              return Row(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Expanded(
                    child:
                    tuition,
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  Expanded(
                    child:
                    travel,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FINANCIAL REQUIREMENTS
  // =========================================================

  Widget _buildFinancialRequirements() {
    return _sectionShell(
      child:
      LayoutBuilder(
        builder:
            (
            context,
            constraints,
            ) {
          final stacked =
              constraints
                  .maxWidth <
                  760;

          final text =
          Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              _sectionHeader(
                eyebrow:
                'PROOF OF FUNDS',
                title:
                'Financial requirements for Sweden',
                description:
                'Applicants need to demonstrate sufficient funds for their stay. Funds may be shown through the student’s own account or, where permitted, through a sponsor with supporting documentation.',
              ),
            ],
          );

          final fundCard =
          _glowCard(
            glowColor:
            _neonPurple,
            child:
            Padding(
              padding:
              const EdgeInsets
                  .all(
                22,
              ),
              child:
              Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  _eyebrow(
                    'APPROXIMATE BANK STATEMENT',
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  const Text(
                    '€10,000–€11,000',
                    style:
                    TextStyle(
                      color:
                      _neonPurple,
                      fontSize:
                      38,
                      fontWeight:
                      FontWeight
                          .w900,
                      letterSpacing:
                      -1,
                    ),
                  ),

                  const SizedBox(
                    height: 6,
                  ),

                  Text(
                    'Estimated bank statement amount, depending on the applicable requirements.',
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

                  const SizedBox(
                    height: 18,
                  ),

                  _fundRow(
                    'Main applicant',
                    '13,350 SEK / month',
                  ),

                  _fundRow(
                    'Spouse',
                    '4,440 SEK / month',
                  ),

                  _fundRow(
                    'Each child',
                    '2,643 SEK / month',
                  ),
                ],
              ),
            ),
          );

          if (stacked) {
            return Column(
              children: [
                text,
                const SizedBox(
                  height: 20,
                ),
                fundCard,
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              Expanded(
                flex: 6,
                child:
                text,
              ),
              const SizedBox(
                width: 22,
              ),
              Expanded(
                flex: 4,
                child:
                fundCard,
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // PROCESS
  // =========================================================

  Widget _buildProcess() {
    final steps =
    [
      _ProcessData(
        '01',
        Icons.school_rounded,
        'Choose your program',
        'Select a suitable Bachelor’s or Master’s program.',
      ),
      _ProcessData(
        '02',
        Icons.description_rounded,
        'Prepare documents',
        'Prepare your passport, academic documents, CV, motivation letter, and English test.',
      ),
      _ProcessData(
        '03',
        Icons.language_rounded,
        'Apply online',
        'Submit your application and wait for the admission decision.',
      ),
      _ProcessData(
        '04',
        Icons.video_call_rounded,
        'Complete interview',
        'Attend an online interview where required.',
      ),
      _ProcessData(
        '05',
        Icons.badge_rounded,
        'Apply for residence permit',
        'Submit your residence permit application after admission.',
      ),
      _ProcessData(
        '06',
        Icons.flight_takeoff_rounded,
        'Travel to Sweden',
        'Complete your preparations and travel after approval.',
      ),
    ];

    return _sectionShell(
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
            'How to study in Sweden',
            description:
            'Follow a clear step-by-step process from choosing your program to preparing for departure.',
          ),

          const SizedBox(
            height: 22,
          ),

          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final cross =
              constraints
                  .maxWidth >=
                  1000
                  ? 3
                  : constraints
                  .maxWidth >=
                  650
                  ? 2
                  : 1;

              final width =
                  (constraints
                      .maxWidth -
                      ((cross - 1) *
                          12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children:
                steps
                    .map(
                      (
                      step,
                      ) =>
                      SizedBox(
                        width:
                        width,
                        child:
                        _processStep(
                          step,
                        ),
                      ),
                ).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // EVERYTHING YOU NEED
  // =========================================================

  Widget _buildEverythingYouNeed() {
    final items =
    [
      _SummaryData(
        Icons.description_rounded,
        'Required Documents',
        'Passport copy, academic certificates, transcripts, English language proof, CV, motivation letter, and passport photograph.',
      ),
      _SummaryData(
        Icons.account_balance_wallet_rounded,
        'Proof of Funds',
        'Estimated €10,000–€11,000 bank statement, depending on the applicable requirements.',
      ),
      _SummaryData(
        Icons.payments_rounded,
        'First-Year Budget',
        'Consider tuition, living expenses, residence permit, travel, and other study-related costs.',
      ),
      _SummaryData(
        Icons.home_work_rounded,
        'Monthly Living Expenses',
        'Main applicant 13,350 SEK, spouse 4,440 SEK, and each child 2,643 SEK.',
      ),
      _SummaryData(
        Icons.calendar_month_rounded,
        'Autumn 2027 Intake',
        'Applications are expected to open in October 2026 for the Autumn 2027 intake.',
      ),
      _SummaryData(
        Icons.mark_email_read_rounded,
        'Admission Notification',
        'Admission results are announced according to the official application timeline.',
      ),
    ];

    return _sectionShell(
      child:
      Column(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          _sectionHeader(
            eyebrow:
            'BEFORE YOU APPLY',
            title:
            'Everything you need in one place',
            description:
            'Review the main documents, financial requirements, living costs, and admission timeline before you apply to study in Sweden.',
          ),

          const SizedBox(
            height: 22,
          ),

          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final cross =
              constraints
                  .maxWidth >=
                  950
                  ? 3
                  : constraints
                  .maxWidth >=
                  600
                  ? 2
                  : 1;

              final width =
                  (constraints
                      .maxWidth -
                      ((cross - 1) *
                          12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children:
                items
                    .map(
                      (
                      item,
                      ) =>
                      SizedBox(
                        width:
                        width,
                        child:
                        _summaryCard(
                          item,
                        ),
                      ),
                ).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FAQ
  // =========================================================

  Widget _buildFaq() {
    final faqs =
    [
      _FaqData(
        'Which English language test can I use?',
        'The required English language score depends on the university and program. Common requirements may include IELTS, PTE Academic, or TOEFL iBT.',
      ),
      _FaqData(
        'How much money do I need to show?',
        'Financial requirements depend on the current residence permit rules and the length of your stay. The Sweden guidance estimates €10,000–€11,000, but applicants should check the applicable current requirements before applying.',
      ),
      _FaqData(
        'Can my spouse and children come with me?',
        'Eligible students may be able to apply for residence permits for their spouse and children subject to the applicable Swedish immigration requirements.',
      ),
      _FaqData(
        'When does the Autumn 2027 intake open?',
        'For Autumn 2027, applications are expected to begin in October 2026. Always confirm the latest dates through the official admissions timeline before submitting your application.',
      ),
      _FaqData(
        'What are the Master’s admission requirements?',
        'Master’s admission requirements vary by university and program. Your previous degree must normally meet the specific academic requirements of your chosen program.',
      ),
    ];

    return _sectionShell(
      child:
      LayoutBuilder(
        builder:
            (
            context,
            constraints,
            ) {
          final stacked =
              constraints
                  .maxWidth <
                  780;

          final copy =
          Column(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              _sectionHeader(
                eyebrow:
                'QUESTIONS, ANSWERED',
                title:
                'Frequently asked questions about studying in Sweden',
                description:
                'Find answers to common questions about studying, costs, English requirements, family options, and applications.',
              ),
            ],
          );

          final faqList =
          Column(
            children:
            faqs
                .asMap()
                .entries
                .map(
                  (
                  entry,
                  ) =>
                  _faqTile(
                    entry.key,
                    entry.value,
                  ),
            ).toList(),
          );

          if (stacked) {
            return Column(
              children: [
                copy,
                const SizedBox(
                  height: 18,
                ),
                faqList,
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment
                .start,
            children: [
              Expanded(
                flex: 4,
                child:
                copy,
              ),
              const SizedBox(
                width: 22,
              ),
              Expanded(
                flex: 6,
                child:
                faqList,
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // CTA
  // =========================================================

  Widget _buildCta() {
    return Container(
      width:
      double.infinity,
      margin:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        18,
      ),
      child:
      _glowCard(
        glowColor:
        _neonPurple,
        child:
        Padding(
          padding:
          const EdgeInsets.all(
            22,
          ),
          child:
          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final stacked =
                  constraints
                      .maxWidth <
                      650;

              final content =
              Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  _eyebrow(
                    'READY TO STUDY IN SWEDEN',
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Ready to study in Sweden?',
                    style:
                    TextStyle(
                      color:
                      _primaryText,
                      fontSize:
                      27,
                      height:
                      1.2,
                      fontWeight:
                      FontWeight
                          .w900,
                    ),
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Text(
                    'Start with an eligibility check and personalized document guidance.',
                    style:
                    TextStyle(
                      color:
                      _secondaryText,
                      fontSize:
                      13.5,
                      height:
                      1.6,
                    ),
                  ),
                ],
              );

              final button =
              ElevatedButton
                  .icon(
                onPressed:
                _contactUs,
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  _neonPurple,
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
                  size: 18,
                ),
                label:
                const Text(
                  'Book a Consultation ↗',
                  style:
                  TextStyle(
                    fontWeight:
                    FontWeight
                        .w800,
                  ),
                ),
              );

              if (stacked) {
                return Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    content,
                    const SizedBox(
                      height: 18,
                    ),
                    button,
                  ],
                );
              }

              return Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
                crossAxisAlignment:
                CrossAxisAlignment
                    .center,
                children: [
                  Expanded(
                    child:
                    content,
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  button,
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  // =========================================================
  // CONTACT
  // =========================================================

  Widget _buildContact() {
    return _sectionShell(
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
            'Have questions about studying in Sweden?',
            description:
            'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
          ),

          const SizedBox(
            height: 20,
          ),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton
                  .icon(
                onPressed:
                _contactUs,
                style:
                ElevatedButton
                    .styleFrom(
                  backgroundColor:
                  _neonBlue,
                  foregroundColor:
                  _darkBackground,
                  elevation:
                  0,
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
                    BorderRadius
                        .circular(
                      28,
                    ),
                  ),
                ),
                icon:
                const Icon(
                  Icons
                      .chat_bubble_rounded,
                  size: 18,
                ),
                label:
                const Text(
                  'Contact ScholarshipHive',
                  style:
                  TextStyle(
                    fontWeight:
                    FontWeight
                        .w800,
                  ),
                ),
              ),
              OutlinedButton
                  .icon(
                onPressed:
                _callAgent,
                style:
                OutlinedButton
                    .styleFrom(
                  foregroundColor:
                  _primaryText,
                  side:
                  BorderSide(
                    color:
                    _neonPurple
                        .withOpacity(
                      .55,
                    ),
                  ),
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
                    BorderRadius
                        .circular(
                      28,
                    ),
                  ),
                ),
                icon:
                const Icon(
                  Icons.call_rounded,
                  size: 18,
                ),
                label:
                const Text(
                  'Call Agent',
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

          const SizedBox(
            height: 20,
          ),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                label:
                'Instagram',
                url:
                _instagram,
                fallbackIcon:
                Icons
                    .camera_alt_rounded,
              ),
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                label:
                'WhatsApp',
                url:
                _whatsappChannel,
                fallbackIcon:
                Icons
                    .chat_rounded,
              ),
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
                label:
                'Facebook',
                url:
                _facebook,
                fallbackIcon:
                Icons.facebook,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================
  // OFFICES
  // =========================================================

  Widget _buildOffices() {
    final offices =
    [
      _OfficeData(
        city:
        'Lahore',
        address:
        _lahoreAddress,
        icon:
        Icons.location_city_rounded,
      ),
      _OfficeData(
        city:
        'Islamabad',
        address:
        _islamabadAddress,
        icon:
        Icons.account_balance_rounded,
      ),
      _OfficeData(
        city:
        'Minchinabad',
        address:
        _minchinabadAddress,
        icon:
        Icons.place_rounded,
      ),
    ];

    return _sectionShell(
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
            'Visit ScholarshipHive Edutancy',
            description:
            'Get in-person guidance from our study abroad consultants in Pakistan.',
          ),

          const SizedBox(
            height: 20,
          ),

          LayoutBuilder(
            builder:
                (
                context,
                constraints,
                ) {
              final cross =
              constraints.maxWidth >=
                  900
                  ? 3
                  : constraints
                  .maxWidth >=
                  600
                  ? 2
                  : 1;

              final width =
                  (constraints
                      .maxWidth -
                      ((cross - 1) *
                          12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children:
                offices
                    .map(
                      (
                      office,
                      ) =>
                      SizedBox(
                        width:
                        width,
                        child:
                        _officeCard(
                          office,
                        ),
                      ),
                ).toList(),
              );
            },
          ),
        ],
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
      margin:
      const EdgeInsets.only(
        top: 5,
      ),
      padding:
      const EdgeInsets.fromLTRB(
        22,
        30,
        22,
        26,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? const Color(
          0xFF080C19,
        )
            : const Color(
          0xFF101928,
        ),
        border:
        Border(
          top:
          BorderSide(
            color:
            _neonBlue
                .withOpacity(
              .18,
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
          const Text(
            'ScholarshipHive\nEdutancy',
            style:
            TextStyle(
              color:
              Colors.white,
              fontSize:
              30,
              height:
              1.02,
              fontWeight:
              FontWeight
                  .w900,
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          Text(
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
            style:
            TextStyle(
              color:
              Colors.white
                  .withOpacity(
                .72,
              ),
              fontSize:
              14,
              height:
              1.65,
            ),
          ),

          const SizedBox(
            height: 18,
          ),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _footerAction(
                icon:
                Icons
                    .chat_rounded,
                title:
                'WhatsApp',
                onTap:
                _contactUs,
              ),
              _footerAction(
                icon:
                Icons
                    .call_rounded,
                title:
                _phone,
                onTap:
                _callAgent,
              ),
            ],
          ),

          const SizedBox(
            height: 20,
          ),

          Container(
            width:
            double.infinity,
            height:
            1,
            color:
            Colors.white
                .withOpacity(
              .10,
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          Text(
            '© ScholarshipHive Edutancy • Study Abroad, Scholarships & Visa Consultants',
            style:
            TextStyle(
              color:
              Colors.white
                  .withOpacity(
                .55,
              ),
              fontSize:
              12,
              height:
              1.5,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SECTION SHELL
  // =========================================================

  Widget _sectionShell({
    required Widget child,
  }) {
    return Container(
      width:
      double.infinity,
      margin:
      const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        18,
      ),
      child:
      _glowCard(
        child:
        Padding(
          padding:
          const EdgeInsets
              .all(
            18,
          ),
          child:
          child,
        ),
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
        _eyebrow(
          eyebrow,
        ),

        const SizedBox(
          height: 11,
        ),

        ShaderMask(
          shaderCallback:
              (bounds) {
            return const LinearGradient(
              colors: [
                _neonBlue,
                _neonPurple,
              ],
            ).createShader(
              bounds,
            );
          },
          child:
          Text(
            title,
            style:
            const TextStyle(
              color:
              Colors.white,
              fontSize:
              31,
              height:
              1.12,
              fontWeight:
              FontWeight.w900,
            ),
          ),
        ),

        if (description !=
            null) ...[
          const SizedBox(
            height: 11,
          ),
          Text(
            description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              14.5,
              height:
              1.65,
            ),
          ),
        ],
      ],
    );
  }

  // =========================================================
  // EYEBROW
  // =========================================================

  Widget _eyebrow(
      String text,
      ) {
    return Row(
      mainAxisSize:
      MainAxisSize.min,
      children: [
        Container(
          width:
          27,
          height:
          2,
          decoration:
          BoxDecoration(
            color:
            _neonBlue,
            borderRadius:
            BorderRadius
                .circular(
              10,
            ),
            boxShadow: [
              BoxShadow(
                color:
                _neonBlue
                    .withOpacity(
                  .65,
                ),
                blurRadius:
                9,
              ),
            ],
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Flexible(
          child:
          Text(
            text,
            style:
            const TextStyle(
              color:
              _neonBlue,
              fontSize:
              10.5,
              fontWeight:
              FontWeight
                  .w900,
              letterSpacing:
              1.45,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================================
  // GLOW CARD
  // =========================================================

  Widget _glowCard({
    required Widget child,
    Color glowColor =
        _neonBlue,
  }) {
    return Container(
      width:
      double.infinity,
      decoration:
      BoxDecoration(
        color:
        _cardColor
            .withOpacity(
          _isDark
              ? .94
              : .98,
        ),
        borderRadius:
        BorderRadius
            .circular(
          24,
        ),
        border:
        Border.all(
          color:
          glowColor
              .withOpacity(
            .18,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color:
            glowColor
                .withOpacity(
              .06,
            ),
            blurRadius:
            30,
            spreadRadius:
            -6,
          ),
          BoxShadow(
            color:
            Colors.black
                .withOpacity(
              _isDark
                  ? .20
                  : .05,
            ),
            blurRadius:
            22,
            offset:
            const Offset(
              0,
              10,
            ),
          ),
        ],
      ),
      child:
      child,
    );
  }

  // =========================================================
  // MINI INFO
  // =========================================================

  Widget _miniInfo(
      String title,
      String subtitle,
      ) {
    return Container(
      constraints:
      const BoxConstraints(
        maxWidth:
        310,
      ),
      padding:
      const EdgeInsets
          .symmetric(
        horizontal:
        14,
        vertical:
        12,
      ),
      decoration:
      BoxDecoration(
        color:
        _neonBlue
            .withOpacity(
          .05,
        ),
        borderRadius:
        BorderRadius
            .circular(
          16,
        ),
        border:
        Border.all(
          color:
          _neonBlue
              .withOpacity(
            .15,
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
              13,
              fontWeight:
              FontWeight
                  .w900,
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            subtitle,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              11.5,
              height:
              1.45,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FEATURE CARD
  // =========================================================

  Widget _featureCard(
      _FeatureData item,
      ) {
    return Container(
      padding:
      const EdgeInsets
          .all(
        17,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .018,
        ),
        borderRadius:
        BorderRadius
            .circular(
          20,
        ),
        border:
        Border.all(
          color:
          _neonBlue
              .withOpacity(
            .13,
          ),
        ),
      ),
      child:
      Column(
        mainAxisSize:
        MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Container(
            width:
            47,
            height:
            47,
            decoration:
            BoxDecoration(
              color:
              _neonBlue
                  .withOpacity(
                .08,
              ),
              borderRadius:
              BorderRadius
                  .circular(
                14,
              ),
              border:
              Border.all(
                color:
                _neonBlue
                    .withOpacity(
                  .22,
                ),
              ),
            ),
            child:
            Icon(
              item.icon,
              color:
              _neonBlue,
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          Text(
            item.title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              16,
              fontWeight:
              FontWeight
                  .w900,
            ),
          ),

          const SizedBox(
            height: 7,
          ),

          Text(
            item.description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              13.5,
              height:
              1.6,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // PROGRAM BLOCK
  // =========================================================

  Widget _programBlock({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width:
      double.infinity,
      padding:
      const EdgeInsets
          .all(
        17,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .015,
        ),
        borderRadius:
        BorderRadius
            .circular(
          20,
        ),
        border:
        Border.all(
          color:
          _neonPurple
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
          Container(
            width:
            45,
            height:
            45,
            decoration:
            BoxDecoration(
              color:
              _neonPurple
                  .withOpacity(
                .09,
              ),
              borderRadius:
              BorderRadius
                  .circular(
                13,
              ),
            ),
            child:
            Icon(
              icon,
              color:
              _neonPurple,
            ),
          ),

          const SizedBox(
            width: 12,
          ),

          Expanded(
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
                    16,
                    fontWeight:
                    FontWeight
                        .w900,
                  ),
                ),
                const SizedBox(
                  height: 7,
                ),
                Text(
                  description,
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
          ),
        ],
      ),
    );
  }

  // =========================================================
  // REQUIREMENT CARD
  // =========================================================

  Widget _requirementCard(
      _RequirementCardData item,
      ) {
    return Container(
      padding:
      const EdgeInsets
          .all(
        17,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .015,
        ),
        borderRadius:
        BorderRadius
            .circular(
          20,
        ),
        border:
        Border.all(
          color:
          _neonBlue
              .withOpacity(
            .12,
          ),
        ),
      ),
      child:
      Column(
        mainAxisSize:
        MainAxisSize.min,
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
                43,
                height:
                43,
                decoration:
                BoxDecoration(
                  color:
                  _neonBlue
                      .withOpacity(
                    .08,
                  ),
                  borderRadius:
                  BorderRadius
                      .circular(
                    13,
                  ),
                ),
                child:
                Icon(
                  item.icon,
                  color:
                  _neonBlue,
                ),
              ),
              const SizedBox(
                width: 10,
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
                    15.5,
                    fontWeight:
                    FontWeight
                        .w900,
                    height:
                    1.35,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 14,
          ),

          ...item.points
              .map(
                (
                point,
                ) =>
                Padding(
                  padding:
                  const EdgeInsets
                      .only(
                    bottom: 9,
                  ),
                  child:
                  Row(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      Container(
                        margin:
                        const EdgeInsets
                            .only(
                          top: 6,
                        ),
                        width:
                        6,
                        height:
                        6,
                        decoration:
                        const BoxDecoration(
                          shape:
                          BoxShape.circle,
                          color:
                          _neonPurple,
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        child:
                        Text(
                          point,
                          style:
                          TextStyle(
                            color:
                            _secondaryText,
                            fontSize:
                            12.7,
                            height:
                            1.55,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
          ),

          if (item.note !=
              null) ...[
            const SizedBox(
              height: 3,
            ),
            Container(
              width:
              double.infinity,
              padding:
              const EdgeInsets
                  .all(
                10,
              ),
              decoration:
              BoxDecoration(
                color:
                _neonPurple
                    .withOpacity(
                  .05,
                ),
                borderRadius:
                BorderRadius
                    .circular(
                  12,
                ),
              ),
              child:
              Text(
                'Note: ${item.note}',
                style:
                const TextStyle(
                  color:
                  _neonPurple,
                  fontSize:
                  11.5,
                  height:
                  1.5,
                  fontWeight:
                  FontWeight
                      .w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // =========================================================
  // COST CARD
  // =========================================================

  Widget _costCard({
    required IconData icon,
    required String title,
    required List<_RowData> rows,
  }) {
    return Container(
      padding:
      const EdgeInsets
          .all(
        18,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .015,
        ),
        borderRadius:
        BorderRadius
            .circular(
          20,
        ),
        border:
        Border.all(
          color:
          _neonPurple
              .withOpacity(
            .14,
          ),
        ),
      ),
      child:
      Column(
        mainAxisSize:
        MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Row(
            children: [
              Container(
                width:
                43,
                height:
                43,
                decoration:
                BoxDecoration(
                  color:
                  _neonPurple
                      .withOpacity(
                    .10,
                  ),
                  borderRadius:
                  BorderRadius
                      .circular(
                    13,
                  ),
                ),
                child:
                Icon(
                  icon,
                  color:
                  _neonPurple,
                  size:
                  21,
                ),
              ),
              const SizedBox(
                width: 11,
              ),
              Expanded(
                child:
                Text(
                  title,
                  style:
                  TextStyle(
                    color:
                    _primaryText,
                    fontSize:
                    16,
                    fontWeight:
                    FontWeight
                        .w900,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 15,
          ),

          ...rows.map(
                (
                row,
                ) =>
                _dataRow(
                  row,
                ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // DATA ROW
  // =========================================================

  Widget _dataRow(
      _RowData row,
      ) {
    return Container(
      padding:
      const EdgeInsets
          .symmetric(
        vertical:
        10,
      ),
      decoration:
      BoxDecoration(
        border:
        Border(
          bottom:
          BorderSide(
            color:
            _primaryText
                .withOpacity(
              .07,
            ),
          ),
        ),
      ),
      child:
      Row(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Expanded(
            flex:
            4,
            child:
            Text(
              row.label,
              style:
              TextStyle(
                color:
                _secondaryText,
                fontSize:
                12.5,
                fontWeight:
                FontWeight
                    .w700,
                height:
                1.45,
              ),
            ),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            flex:
            6,
            child:
            Text(
              row.value,
              textAlign:
              TextAlign.right,
              style:
              const TextStyle(
                color:
                _neonBlue,
                fontSize:
                13,
                fontWeight:
                FontWeight
                    .w900,
                height:
                1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FUND ROW
  // =========================================================

  Widget _fundRow(
      String title,
      String value,
      ) {
    return Container(
      width:
      double.infinity,
      margin:
      const EdgeInsets.only(
        bottom:
        10,
      ),
      padding:
      const EdgeInsets
          .symmetric(
        horizontal:
        12,
        vertical:
        11,
      ),
      decoration:
      BoxDecoration(
        color:
        Colors.white
            .withOpacity(
          .025,
        ),
        borderRadius:
        BorderRadius
            .circular(
          13,
        ),
        border:
        Border.all(
          color:
          _neonPurple
              .withOpacity(
            .13,
          ),
        ),
      ),
      child:
      Row(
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
                _secondaryText,
                fontSize:
                12.5,
                fontWeight:
                FontWeight
                    .w700,
              ),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Flexible(
            child:
            Text(
              value,
              textAlign:
              TextAlign.right,
              style:
              const TextStyle(
                color:
                _neonPurple,
                fontSize:
                12.5,
                fontWeight:
                FontWeight
                    .w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // PROCESS STEP
  // =========================================================

  Widget _processStep(
      _ProcessData step,
      ) {
    return Container(
      padding:
      const EdgeInsets
          .all(
        17,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .015,
        ),
        borderRadius:
        BorderRadius
            .circular(
          20,
        ),
        border:
        Border.all(
          color:
          _neonBlue
              .withOpacity(
            .12,
          ),
        ),
      ),
      child:
      Column(
        mainAxisSize:
        MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Row(
            children: [
              Container(
                width:
                44,
                height:
                44,
                alignment:
                Alignment.center,
                decoration:
                BoxDecoration(
                  shape:
                  BoxShape.circle,
                  gradient:
                  const LinearGradient(
                    colors: [
                      _neonBlue,
                      _neonPurple,
                    ],
                  ),
                ),
                child:
                Text(
                  step.number,
                  style:
                  const TextStyle(
                    color:
                    Colors.white,
                    fontSize:
                    13,
                    fontWeight:
                    FontWeight
                        .w900,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                step.icon,
                color:
                _neonBlue,
                size:
                21,
              ),
            ],
          ),

          const SizedBox(
            height: 15,
          ),

          Text(
            step.title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              15.5,
              fontWeight:
              FontWeight
                  .w900,
              height:
              1.35,
            ),
          ),

          const SizedBox(
            height: 7,
          ),

          Text(
            step.description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              12.8,
              height:
              1.55,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SUMMARY CARD
  // =========================================================

  Widget _summaryCard(
      _SummaryData item,
      ) {
    return Container(
      padding:
      const EdgeInsets
          .all(
        17,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .015,
        ),
        borderRadius:
        BorderRadius
            .circular(
          20,
        ),
        border:
        Border.all(
          color:
          _neonBlue
              .withOpacity(
            .12,
          ),
        ),
      ),
      child:
      Column(
        mainAxisSize:
        MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Container(
            width:
            45,
            height:
            45,
            decoration:
            BoxDecoration(
              color:
              _neonBlue
                  .withOpacity(
                .08,
              ),
              borderRadius:
              BorderRadius
                  .circular(
                13,
              ),
            ),
            child:
            Icon(
              item.icon,
              color:
              _neonBlue,
              size:
              21,
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          Text(
            item.title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              15.5,
              fontWeight:
              FontWeight
                  .w900,
            ),
          ),

          const SizedBox(
            height: 7,
          ),

          Text(
            item.description,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize:
              12.8,
              height:
              1.58,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FAQ TILE
  // =========================================================

  Widget _faqTile(
      int index,
      _FaqData faq,
      ) {
    return Container(
      margin:
      const EdgeInsets
          .only(
        bottom:
        10,
      ),
      decoration:
      BoxDecoration(
        color:
        _isDark
            ? Colors.white
            .withOpacity(
          .025,
        )
            : Colors.black
            .withOpacity(
          .015,
        ),
        borderRadius:
        BorderRadius
            .circular(
          18,
        ),
        border:
        Border.all(
          color:
          _neonPurple
              .withOpacity(
            .12,
          ),
        ),
      ),
      child:
      Theme(
        data:
        Theme.of(
          context,
        ).copyWith(
          dividerColor:
          Colors.transparent,
        ),
        child:
        ExpansionTile(
          tilePadding:
          const EdgeInsets
              .symmetric(
            horizontal:
            15,
            vertical:
            4,
          ),
          childrenPadding:
          const EdgeInsets
              .fromLTRB(
            15,
            0,
            15,
            15,
          ),
          iconColor:
          _neonBlue,
          collapsedIconColor:
          _neonPurple,
          leading:
          Container(
            width:
            32,
            height:
            32,
            alignment:
            Alignment
                .center,
            decoration:
            BoxDecoration(
              shape:
              BoxShape
                  .circle,
              color:
              _neonPurple
                  .withOpacity(
                .08,
              ),
            ),
            child:
            Text(
              '${index + 1}',
              style:
              const TextStyle(
                color:
                _neonPurple,
                fontSize:
                12,
                fontWeight:
                FontWeight
                    .w900,
              ),
            ),
          ),
          title:
          Text(
            faq.question,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize:
              13.5,
              height:
              1.4,
              fontWeight:
              FontWeight
                  .w800,
            ),
          ),
          children: [
            Align(
              alignment:
              Alignment
                  .centerLeft,
              child:
              Text(
                faq.answer,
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
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // SOCIAL BUTTON
  // =========================================================

  Widget _socialButton({
    required String image,
    required String label,
    required String url,
    required IconData fallbackIcon,
  }) {
    return InkWell(
      onTap: () =>
          _launch(
            Uri.parse(
              url,
            ),
          ),
      borderRadius:
      BorderRadius
          .circular(
        15,
      ),
      child:
      Tooltip(
        message:
        label,
        child:
        Container(
          width:
          56,
          height:
          56,
          padding:
          const EdgeInsets
              .all(
            7,
          ),
          decoration:
          BoxDecoration(
            color:
            Colors.white
                .withOpacity(
              .96,
            ),
            borderRadius:
            BorderRadius
                .circular(
              15,
            ),
            border:
            Border.all(
              color:
              _neonBlue
                  .withOpacity(
                .22,
              ),
            ),
          ),
          child:
          ClipRRect(
            borderRadius:
            BorderRadius
                .circular(
              10,
            ),
            child:
            Image.network(
              image,
              fit:
              BoxFit.contain,
              errorBuilder:
                  (
                  context,
                  error,
                  stackTrace,
                  ) =>
                  Icon(
                    fallbackIcon,
                    color:
                    _neonBlue,
                    size:
                    25,
                  ),
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // OFFICE CARD
  // =========================================================

  Widget _officeCard(
      _OfficeData office,
      ) {
    return InkWell(
      onTap: () =>
          _openMap(
            office.address,
          ),
      borderRadius:
      BorderRadius
          .circular(
        20,
      ),
      child:
      Container(
        padding:
        const EdgeInsets
            .all(
          17,
        ),
        decoration:
        BoxDecoration(
          color:
          _isDark
              ? Colors.white
              .withOpacity(
            .025,
          )
              : Colors.black
              .withOpacity(
            .015,
          ),
          borderRadius:
          BorderRadius
              .circular(
            20,
          ),
          border:
          Border.all(
            color:
            _neonPurple
                .withOpacity(
              .12,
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
                  43,
                  height:
                  43,
                  decoration:
                  BoxDecoration(
                    color:
                    _neonPurple
                        .withOpacity(
                      .09,
                    ),
                    borderRadius:
                    BorderRadius
                        .circular(
                      13,
                    ),
                  ),
                  child:
                  Icon(
                    office.icon,
                    color:
                    _neonPurple,
                  ),
                ),
                const SizedBox(
                  width: 11,
                ),
                Expanded(
                  child:
                  Text(
                    office.city,
                    style:
                    TextStyle(
                      color:
                      _primaryText,
                      fontSize:
                      17,
                      fontWeight:
                      FontWeight
                          .w900,
                    ),
                  ),
                ),
                const Icon(
                  Icons
                      .open_in_new_rounded,
                  color:
                  _neonBlue,
                  size:
                  18,
                ),
              ],
            ),

            const SizedBox(
              height: 12,
            ),

            Text(
              office.address,
              style:
              TextStyle(
                color:
                _secondaryText,
                fontSize:
                12.5,
                height:
                1.6,
              ),
            ),

            const SizedBox(
              height: 9,
            ),

            const Text(
              'Open in Google Maps ↗',
              style:
              TextStyle(
                color:
                _neonBlue,
                fontSize:
                11.5,
                fontWeight:
                FontWeight
                    .w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // FOOTER ACTION
  // =========================================================

  Widget _footerAction({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap:
      onTap,
      borderRadius:
      BorderRadius
          .circular(
        15,
      ),
      child:
      Container(
        padding:
        const EdgeInsets
            .symmetric(
          horizontal:
          13,
          vertical:
          10,
        ),
        decoration:
        BoxDecoration(
          borderRadius:
          BorderRadius
              .circular(
            15,
          ),
          border:
          Border.all(
            color:
            _neonBlue
                .withOpacity(
              .18,
            ),
          ),
          color:
          Colors.white
              .withOpacity(
            .04,
          ),
        ),
        child:
        Row(
          mainAxisSize:
          MainAxisSize
              .min,
          children: [
            Icon(
              icon,
              color:
              _neonBlue,
              size:
              18,
            ),
            const SizedBox(
              width: 8,
            ),
            Text(
              title,
              style:
              const TextStyle(
                color:
                Colors.white,
                fontSize:
                12.5,
                fontWeight:
                FontWeight
                    .w700,
              ),
            ),
          ],
        ),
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
            BorderRadius
                .circular(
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
                _neonBlue
                    .withOpacity(
                  .24,
                ),
              ),
            ),
            child:
            const Center(
              child:
              Icon(
                Icons
                    .image_not_supported_outlined,
                color:
                _neonBlue,
                size:
                44,
              ),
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
                _neonBlue,
                strokeWidth:
                2,
              ),
            ),
          );
        },
      ),
    );
  }
}

// =========================================================
// DATA CLASSES
// =========================================================

class _FeatureData {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _RequirementCardData {
  final IconData icon;
  final String title;
  final List<String> points;
  final String? note;

  const _RequirementCardData({
    required this.icon,
    required this.title,
    required this.points,
    required this.note,
  });
}

class _RowData {
  final String label;
  final String value;

  const _RowData(
      this.label,
      this.value,
      );
}

class _ProcessData {
  final String number;
  final IconData icon;
  final String title;
  final String description;

  const _ProcessData(
      this.number,
      this.icon,
      this.title,
      this.description,
      );
}

class _SummaryData {
  final IconData icon;
  final String title;
  final String description;

  const _SummaryData(
      this.icon,
      this.title,
      this.description,
      );
}

class _FaqData {
  final String question;
  final String answer;

  const _FaqData(
      this.question,
      this.answer,
      );
}

class _OfficeData {
  final String city;
  final String address;
  final IconData icon;

  const _OfficeData({
    required this.city,
    required this.address,
    required this.icon,
  });
}

// =========================================================
// ANIMATED BACKGROUND
// =========================================================

class _NeonBackground
    extends StatefulWidget {
  const _NeonBackground();

  @override
  State<_NeonBackground>
  createState() =>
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
      BuildContext context,
      ) {
    return RepaintBoundary(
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
              progress:
              _controller
                  .value,
            ),
            child:
            const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

// =========================================================
// NEON PAINTER
// =========================================================

class _NeonPainter
    extends CustomPainter {
  final double progress;

  _NeonPainter({
    required this.progress,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final paint =
    Paint();

    // -------------------------------------------------------
    // BLUE GLOW
    // -------------------------------------------------------

    final blueGlow =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          _neonBlue
              .withOpacity(
            .065,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center:
          Offset(
            size.width *
                .16,
            size.height *
                .16,
          ),
          radius:
          size.width *
              .42,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width *
            .16,
        size.height *
            .16,
      ),
      size.width *
          .42,
      blueGlow,
    );

    // -------------------------------------------------------
    // PURPLE GLOW
    // -------------------------------------------------------

    final purpleGlow =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          _neonPurple
              .withOpacity(
            .055,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center:
          Offset(
            size.width *
                .88,
            size.height *
                .60,
          ),
          radius:
          size.width *
              .46,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width *
            .88,
        size.height *
            .60,
      ),
      size.width *
          .46,
      purpleGlow,
    );

    // -------------------------------------------------------
    // GRID
    // -------------------------------------------------------

    paint
      ..style =
          PaintingStyle.stroke
      ..strokeWidth =
      .6
      ..color =
      _neonBlue
          .withOpacity(
        .035,
      );

    const double gridSize =
    46;

    for (
    double x = 0;
    x <=
        size.width;
    x +=
        gridSize
    ) {
      canvas.drawLine(
        Offset(
          x,
          0,
        ),
        Offset(
          x,
          size.height,
        ),
        paint,
      );
    }

    for (
    double y = 0;
    y <=
        size.height;
    y +=
        gridSize
    ) {
      canvas.drawLine(
        Offset(
          0,
          y,
        ),
        Offset(
          size.width,
          y,
        ),
        paint,
      );
    }

    // -------------------------------------------------------
    // MOVING DOTS
    // -------------------------------------------------------

    paint.style =
        PaintingStyle.fill;

    for (
    int i = 0;
    i < 90;
    i++
    ) {
      final baseX =
          ((i * 47) %
              1000) /
              1000;

      final baseY =
          ((i * 89) %
              1000) /
              1000;

      final phase =
          (i % 17) /
              17;

      final wave =
          math.sin(
            (progress *
                math.pi *
                2) +
                phase *
                    math.pi *
                    2,
          ) *
              8;

      final x =
          baseX *
              size.width +
              wave;

      final y =
          baseY *
              size.height -
              (progress *
                  18 *
                  ((i % 4) +
                      1));

      final wrappedY =
      y %
          size.height <
          0
          ? y %
          size.height +
          size.height
          : y %
          size.height;

      final radius =
          .55 +
              ((i % 4) *
                  .18);

      final blue =
          i.isEven;

      paint.color =
          (blue
              ? _neonBlue
              : _neonPurple)
              .withOpacity(
            .16 +
                ((i % 3) *
                    .06),
          );

      canvas.drawCircle(
        Offset(
          x %
              size.width,
          wrappedY,
        ),
        radius,
        paint,
      );
    }

    // -------------------------------------------------------
    // SOFT LINES
    // -------------------------------------------------------

    paint
      ..strokeWidth =
      1
      ..color =
      _neonPurple
          .withOpacity(
        .035,
      );

    for (
    int i = 0;
    i < 6;
    i++
    ) {
      final y =
          size.height *
              ((i + 1) /
                  7);

      canvas.drawLine(
        Offset(
          0,
          y +
              math.sin(
                progress *
                    math.pi *
                    2,
              ) *
                  8,
        ),
        Offset(
          size.width,
          y,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant
      _NeonPainter
      oldDelegate,
      ) {
    return oldDelegate
        .progress !=
        progress;
  }
}