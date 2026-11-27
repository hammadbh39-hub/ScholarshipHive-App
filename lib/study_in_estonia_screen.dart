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

class StudyInEstoniaScreen extends StatefulWidget {
  const StudyInEstoniaScreen({super.key});

  @override
  State<StudyInEstoniaScreen> createState() =>
      _StudyInEstoniaScreenState();
}

class _StudyInEstoniaScreenState
    extends State<StudyInEstoniaScreen> {
  // =========================================================
  // LINKS
  // =========================================================

  static const String _whatsappChannel =
      'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

  static const String _instagram =
      'https://www.instagram.com/scholarshiphiveedutancy/';

  static const String _facebook =
      'https://www.facebook.com/AbdulWahabTBO/';

  static const String _phone = '+923111101421';

  // =========================================================
  // OFFICES
  // =========================================================

  static const String _lahoreAddress =
      '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan';

  static const String _islamabadAddress =
      '2- P3CF+4CM Islamabad, Pakistan';

  static const String _minchinabadAddress =
      '5H68+WMC Minchinabad, Pakistan';

  // =========================================================
  // THEME
  // =========================================================

  Color get _pageBackground =>
      _isDark ? _darkBackground : _lightBackground;

  Color get _cardColor =>
      _isDark ? _darkCard : _lightCard;

  Color get _primaryText =>
      _isDark ? _darkWhite : _lightText;

  Color get _secondaryText =>
      _isDark ? _darkSecondary : _lightSecondary;

  bool get _isDark =>
      ThemeController.themeMode.value == ThemeMode.dark;

  // =========================================================
  // LIFECYCLE
  // =========================================================

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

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
  // CALL
  // =========================================================

  Future<void> _callAgent() async {
    await _launch(
      Uri.parse('tel:$_phone'),
    );
  }

  // =========================================================
  // MAP
  // =========================================================

  Future<void> _openMap(String address) async {
    final encoded = Uri.encodeComponent(address);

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
      valueListenable: ThemeController.themeMode,
      builder: (context, mode, _) {
        final isDark = mode == ThemeMode.dark;

        return Scaffold(
          backgroundColor:
          isDark ? _darkBackground : _lightBackground,

          drawer: AppDrawer(
            currentPage: 'Study in Estonia',
          ),

          appBar: AppBar(
            elevation: 0,
            backgroundColor:
            isDark ? _darkBackground : _lightBackground,
            foregroundColor:
            isDark ? _darkWhite : _lightText,
            titleSpacing: 8,
            title: const Text(
              'Study in Estonia',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: .2,
              ),
            ),
            actions: [
              IconButton(
                tooltip: isDark
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                onPressed: ThemeController.toggleTheme,
                icon: Icon(
                  isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: _neonBlue,
                ),
              ),
              IconButton(
                tooltip: 'Call Agent',
                onPressed: _callAgent,
                icon: const Icon(
                  Icons.call_rounded,
                  color: _neonPurple,
                ),
              ),
              IconButton(
                tooltip: 'WhatsApp',
                onPressed: _contactUs,
                icon: const Icon(
                  Icons.chat_rounded,
                  color: _neonBlue,
                ),
              ),
              const SizedBox(width: 5),
            ],
          ),

          floatingActionButton: FloatingActionButton.extended(
            onPressed: _callAgent,
            backgroundColor: _neonPurple,
            foregroundColor: Colors.white,
            icon: const Icon(
              Icons.call_rounded,
            ),
            label: const Text(
              'Call Agent',
              style: TextStyle(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          body: Stack(
            children: [
              const Positioned.fill(
                child: IgnorePointer(
                  child: _NeonBackground(),
                ),
              ),

              SafeArea(
                top: false,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(
                    bottom: 32,
                  ),
                  child: Column(
                    children: [
                      _buildHero(),
                      _buildWhyEstonia(),
                      _buildStudyFields(),
                      _buildEligibility(),
                      _buildCosts(),
                      _buildFinancialRequirement(),
                      _buildVisaProcess(),
                      _buildUniversities(),
                      _buildFaq(),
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
      padding: const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        34,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 820;

          final intro = Container(
            padding: const EdgeInsets.all(4),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                _eyebrow(
                  'BACHELOR & MASTERS',
                ),

                const SizedBox(height: 18),

                ShaderMask(
                  shaderCallback: (bounds) {
                    return const LinearGradient(
                      colors: [
                        _neonBlue,
                        _neonPurple,
                      ],
                    ).createShader(bounds);
                  },
                  child: const Text(
                    'Study in\nEstonia\nPlan it right',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 50,
                      height: .98,
                      letterSpacing: -1.8,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  'Study in Estonia with ScholarshipHive Edutancy and explore Europe’s fast-growing digital study destination — a safe environment, affordable education, and recognized European degrees for international students.',
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 15,
                    height: 1.72,
                  ),
                ),

                const SizedBox(height: 20),

                LayoutBuilder(
                  builder: (context, buttonConstraints) {
                    final stackButtons =
                        buttonConstraints.maxWidth < 480;

                    if (stackButtons) {
                      return Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                        children: [
                          ElevatedButton.icon(
                            onPressed: _contactUs,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _neonBlue,
                              foregroundColor:
                              _darkBackground,
                              elevation: 0,
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 15,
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
                              'Start Your Application ↗',
                              style: TextStyle(
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 11),
                          OutlinedButton.icon(
                            onPressed: () {
                              _scrollTo(
                                6,
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              foregroundColor:
                              _primaryText,
                              side: BorderSide(
                                color:
                                _neonPurple.withOpacity(
                                  .55,
                                ),
                              ),
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 15,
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
                              Icons.school_rounded,
                              size: 18,
                            ),
                            label: const Text(
                              'View Universities ↓',
                              style: TextStyle(
                                fontWeight:
                                FontWeight.w800,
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
                        ElevatedButton.icon(
                          onPressed: _contactUs,
                          style:
                          ElevatedButton.styleFrom(
                            backgroundColor:
                            _neonBlue,
                            foregroundColor:
                            _darkBackground,
                            elevation: 0,
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 15,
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
                            'Start Your Application ↗',
                            style: TextStyle(
                              fontWeight:
                              FontWeight.w800,
                            ),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: _contactUs,
                          style:
                          OutlinedButton.styleFrom(
                            foregroundColor:
                            _primaryText,
                            side: BorderSide(
                              color:
                              _neonPurple.withOpacity(
                                .55,
                              ),
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 15,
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
                            Icons.school_rounded,
                            size: 18,
                          ),
                          label: const Text(
                            'View Universities ↓',
                            style: TextStyle(
                              fontWeight:
                              FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 24),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _miniInfo(
                      '150+ Programs',
                      'English-taught Bachelor’s, Master’s & PhD',
                    ),
                    _miniInfo(
                      'Family Visa Available',
                      'Safe & female-friendly environment',
                    ),
                  ],
                ),
              ],
            ),
          );

          final image = _glowCard(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: _networkImage(
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/estonia-scaled.jpg',
                height: wide ? 540 : 330,
                fit: BoxFit.cover,
                radius: BorderRadius.circular(22),
              ),
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: intro,
                ),
                const SizedBox(width: 28),
                Expanded(
                  child: image,
                ),
              ],
            );
          }

          return Column(
            children: [
              intro,
              const SizedBox(height: 22),
              image,
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // WHY ESTONIA
  // =========================================================

  Widget _buildWhyEstonia() {
    final items = [
      _FeatureData(
        icon: Icons.security_rounded,
        title: 'Safe & Peaceful Country',
        description:
        'Very low crime rate, a female-friendly environment, and family visa available.',
      ),
      _FeatureData(
        icon: Icons.computer_rounded,
        title: 'Digital & IT Leader',
        description:
        'Cyber security, artificial intelligence, software development, and business technology.',
      ),
      _FeatureData(
        icon: Icons.public_rounded,
        title: 'European Union Country',
        description:
        'Schengen access, international degree value, and travel access across Europe.',
      ),
      _FeatureData(
        icon: Icons.school_rounded,
        title: 'Study in English',
        description:
        '150+ English-taught programs at Bachelor’s, Master’s, and PhD levels.',
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'WHY CHOOSE ESTONIA',
            title: 'Why Study in Estonia for a Global Future',
            description:
            'Estonia offers the perfect blend of quality education, innovation, safety, and opportunities for a global future.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final cross =
              constraints.maxWidth >= 900
                  ? 4
                  : constraints.maxWidth >= 580
                  ? 2
                  : 1;

              final itemWidth =
                  (constraints.maxWidth -
                      ((cross - 1) * 12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: items
                    .map(
                      (item) => SizedBox(
                    width: itemWidth,
                    child: _featureCard(item),
                  ),
                )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // STUDY FIELDS
  // =========================================================

  Widget _buildStudyFields() {
    final items = [
      _SimpleCardData(
        label: 'FIELD',
        icon: Icons.computer_rounded,
        title: 'IT & Technology',
        description:
        'Cyber Security, Artificial Intelligence, Data Science, Game Development.',
      ),
      _SimpleCardData(
        label: 'FIELD',
        icon: Icons.business_center_rounded,
        title: 'Business Programs',
        description:
        'Business Administration, International Business, Marketing, Finance.',
      ),
      _SimpleCardData(
        label: 'FIELD',
        icon: Icons.palette_rounded,
        title: 'Creative Fields',
        description:
        'Arts & Design, Music, Theatre, Media Studies.',
      ),
      _SimpleCardData(
        label: 'FIELD',
        icon: Icons.biotech_rounded,
        title: 'Science & Health',
        description:
        'Biomedical Science, Public Health, Medical-related programs.',
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'POPULAR STUDY FIELDS',
            title: 'Choose From a Wide Range',
            description:
            'In-demand programs across Estonia’s leading universities.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final cross =
              constraints.maxWidth >= 900
                  ? 4
                  : constraints.maxWidth >= 580
                  ? 2
                  : 1;

              final width =
                  (constraints.maxWidth -
                      ((cross - 1) * 12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: items
                    .map(
                      (item) => SizedBox(
                    width: width,
                    child: _studyFieldCard(item),
                  ),
                )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // ELIGIBILITY
  // =========================================================

  Widget _buildEligibility() {
    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'ELIGIBILITY CRITERIA',
            title: 'Check Where You Stand',
            description:
            'Requirements for Bachelor’s and Master’s applicants.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final stacked =
                  constraints.maxWidth < 700;

              if (stacked) {
                return Column(
                  children: [
                    _eligibilityCard(
                      title:
                      'Bachelor’s Degree (3 Years)',
                      rows: [
                        _RowData(
                          'Education',
                          '12 years of education',
                        ),
                        _RowData(
                          'Academic record',
                          'Good academic record',
                        ),
                        _RowData(
                          'Language',
                          'IELTS 6.0 or equivalent',
                        ),
                      ],
                      note:
                      'PTE accepted with limited acceptance.',
                    ),
                    const SizedBox(height: 12),
                    _eligibilityCard(
                      title:
                      'Master’s Degree (1.5–2 Years)',
                      rows: [
                        _RowData(
                          'Prerequisite',
                          'Completed Bachelor’s degree',
                        ),
                        _RowData(
                          'Language',
                          'IELTS 6.0 – 6.5',
                        ),
                      ],
                      note:
                      'PTE accepted with limited acceptance.',
                    ),
                  ],
                );
              }

              return Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _eligibilityCard(
                      title:
                      'Bachelor’s Degree (3 Years)',
                      rows: [
                        _RowData(
                          'Education',
                          '12 years of education',
                        ),
                        _RowData(
                          'Academic record',
                          'Good academic record',
                        ),
                        _RowData(
                          'Language',
                          'IELTS 6.0 or equivalent',
                        ),
                      ],
                      note:
                      'PTE accepted with limited acceptance.',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _eligibilityCard(
                      title:
                      'Master’s Degree (1.5–2 Years)',
                      rows: [
                        _RowData(
                          'Prerequisite',
                          'Completed Bachelor’s degree',
                        ),
                        _RowData(
                          'Language',
                          'IELTS 6.0 – 6.5',
                        ),
                      ],
                      note:
                      'PTE accepted with limited acceptance.',
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 14),

          LayoutBuilder(
            builder: (context, constraints) {
              final stacked =
                  constraints.maxWidth < 700;

              final intake = _infoPanel(
                icon: Icons.calendar_month_rounded,
                title: 'Intakes in Estonia',
                rows: [
                  _RowData(
                    'Fall Intake',
                    'Main Intake',
                  ),
                  _RowData(
                    'Spring Intake',
                    'Limited Programs',
                  ),
                  _RowData(
                    'Applications open',
                    'March – April',
                  ),
                ],
              );

              final documents = _infoPanel(
                icon: Icons.description_rounded,
                title: 'Document Checklist',
                rows: [
                  _RowData(
                    'Core',
                    'Passport, Admission Letter',
                  ),
                  _RowData(
                    'Language',
                    'IELTS / PTE Certificate',
                  ),
                  _RowData(
                    'Other',
                    'Health Insurance, Accommodation Proof, Bank Statement',
                  ),
                ],
              );

              if (stacked) {
                return Column(
                  children: [
                    intake,
                    const SizedBox(height: 12),
                    documents,
                  ],
                );
              }

              return Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Expanded(child: intake),
                  const SizedBox(width: 12),
                  Expanded(child: documents),
                ],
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
      id: 'costs',
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'TUITION & LIVING COSTS',
            title: 'See the Full Picture',
            description:
            'What tuition and monthly living costs look like in Estonia.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final stacked =
                  constraints.maxWidth < 700;

              final tuition = _costCard(
                icon: Icons.school_rounded,
                title: 'Tuition Fees (Per Year)',
                rows: [
                  _RowData(
                    'Bachelor’s Programs',
                    '€1,600 – €7,500',
                  ),
                  _RowData(
                    'Master’s Programs',
                    '€2,500 – €8,000',
                  ),
                  _RowData(
                    'Medical Programs',
                    'From €13,000',
                  ),
                ],
              );

              final living = _costCard(
                icon: Icons.home_work_rounded,
                title: 'Living Cost (Monthly)',
                rows: [
                  _RowData(
                    'Accommodation',
                    '€250 – €500',
                  ),
                  _RowData(
                    'Food',
                    '€150 – €250',
                  ),
                  _RowData(
                    'Transport',
                    '€30 – €50',
                  ),
                  _RowData(
                    'Other expenses',
                    '€70 – €100',
                  ),
                  _RowData(
                    'Total average',
                    '€700 – €800 / month',
                  ),
                ],
              );

              if (stacked) {
                return Column(
                  children: [
                    tuition,
                    const SizedBox(height: 12),
                    living,
                  ],
                );
              }

              return Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Expanded(child: tuition),
                  const SizedBox(width: 12),
                  Expanded(child: living),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // FINANCIAL REQUIREMENT
  // =========================================================

  Widget _buildFinancialRequirement() {
    return _sectionShell(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth < 760;

          final copy = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _sectionHeader(
                eyebrow: 'FINANCIAL REQUIREMENT',
                title: 'Make Your Funds Easy to Justify',
                description:
                'International students must show proof of sufficient funds to cover tuition fees and living expenses, as per Estonian immigration requirements. Funds can be shown through a personal bank statement, education loan sanction letter, sponsorship letter with sponsor’s bank statement, or a fixed deposit/savings account.',
              ),
            ],
          );

          final financialCard = _glowCard(
            glowColor: _neonPurple,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    '€9,600',
                    style: const TextStyle(
                      color: _neonPurple,
                      fontSize: 42,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Minimum financial requirement per year',
                    style: TextStyle(
                      color: _primaryText,
                      fontSize: 17,
                      height: 1.45,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '(Estonian immigration requirement).',
                    style: TextStyle(
                      color: _secondaryText,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Container(
                    width: double.infinity,
                    height: 1,
                    color:
                    _neonPurple.withOpacity(.18),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'Recommended budget',
                    style: TextStyle(
                      color: _neonBlue,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    '€20,000–€25,000 / year',
                    style: TextStyle(
                      color: _primaryText,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Recommended for a comfortable study and living experience.',
                    style: TextStyle(
                      color: _secondaryText,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    'Bank statement (12 months)',
                    style: TextStyle(
                      color: _primaryText,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Bachelor’s & Master’s: Solo €10,560 • Family €25,200\nPhD: Solo €10,560 • Family €8,448',
                    style: TextStyle(
                      color: _secondaryText,
                      fontSize: 13,
                      height: 1.65,
                    ),
                  ),
                ],
              ),
            ),
          );

          if (stacked) {
            return Column(
              children: [
                copy,
                const SizedBox(height: 18),
                financialCard,
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: copy,
              ),
              const SizedBox(width: 22),
              Expanded(
                flex: 4,
                child: financialCard,
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // VISA PROCESS
  // =========================================================

  Widget _buildVisaProcess() {
    final steps = [
      _ProcessData(
        '01',
        Icons.school_rounded,
        'Apply to University',
        'Submit your application online with the required documents.',
      ),
      _ProcessData(
        '02',
        Icons.mark_email_read_rounded,
        'Receive Offer Letter',
        'Get an official offer letter once your application is accepted.',
      ),
      _ProcessData(
        '03',
        Icons.payments_rounded,
        'Pay Tuition Deposit',
        'Pay the required tuition deposit or full fee as instructed.',
      ),
      _ProcessData(
        '04',
        Icons.folder_copy_rounded,
        'Prepare Visa Documents',
        'Organize proof of funds, health insurance, passport, and photos.',
      ),
      _ProcessData(
        '05',
        Icons.assignment_rounded,
        'Submit Visa Application',
        'Apply for a D-Type Long-Term Visa at the nearest Estonian Embassy/Consulate.',
      ),
      _ProcessData(
        '06',
        Icons.badge_rounded,
        'Receive Residence Permit',
        'Once approved, you’ll receive your Estonian Residence Permit (TRP).',
      ),
      _ProcessData(
        '07',
        Icons.flight_takeoff_rounded,
        'Fly to Estonia',
        'Book your tickets and get ready for your journey to Estonia.',
      ),
      _ProcessData(
        '✓',
        Icons.verified_rounded,
        'Visa Processed Via',
        'Embassies such as Hungary, UAE (Dubai), or Singapore.',
      ),
    ];

    return _sectionShell(
      id: 'process',
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'STUDY VISA PROCESS',
            title: 'Your Step-by-Step Guide',
            description:
            'The D-Type National Visa process, from application to arrival in Estonia.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final cross =
              constraints.maxWidth >= 1050
                  ? 4
                  : constraints.maxWidth >= 690
                  ? 2
                  : 1;

              final width =
                  (constraints.maxWidth -
                      ((cross - 1) * 12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: steps
                    .map(
                      (step) => SizedBox(
                    width: width,
                    child: _processStep(step),
                  ),
                )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // UNIVERSITIES
  // =========================================================

  Widget _buildUniversities() {
    final universities = [
      _UniversityData(
        'University of Tartu',
        'Estonia’s leading research university, founded 1632, with 15,000+ students and 500+ international students.',
        Icons.account_balance_rounded,
      ),
      _UniversityData(
        'Tallinn University of Technology (TalTech)',
        'The tech powerhouse of the Baltic — engineering, cyber security, AI & software development.',
        Icons.memory_rounded,
      ),
      _UniversityData(
        'Tallinn University',
        'Business & management, humanities, social sciences, and international relations.',
        Icons.business_rounded,
      ),
      _UniversityData(
        'Estonian Academy of Arts (EKA)',
        'Design, architecture, animation & visual arts — where creativity meets innovation.',
        Icons.palette_rounded,
      ),
      _UniversityData(
        'Estonian Academy of Music & Theatre',
        'Specialized programs for music and theatre students.',
        Icons.music_note_rounded,
      ),
      _UniversityData(
        'Tallinn University of Applied Sciences',
        'Practical, industry-focused applied sciences programs.',
        Icons.engineering_rounded,
      ),
    ];

    return _sectionShell(
      id: 'universities',
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'TOP UNIVERSITIES',
            title: 'World-Class Education • Global Opportunities',
            description:
            'Estonian universities offer internationally recognized degrees and a vibrant student experience across Tallinn and Tartu.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final cross =
              constraints.maxWidth >= 1000
                  ? 3
                  : constraints.maxWidth >= 650
                  ? 2
                  : 1;

              final width =
                  (constraints.maxWidth -
                      ((cross - 1) * 12)) /
                      cross;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: universities
                    .map(
                      (university) => SizedBox(
                    width: width,
                    child: _universityCard(
                      university,
                    ),
                  ),
                )
                    .toList(),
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
    final faqs = [
      _FaqData(
        'How much does tuition cost in Estonia?',
        'Bachelor’s programs range from €1,600–€7,500 per year, Master’s from €2,500–€8,000, and Medical programs start from €13,000.',
      ),
      _FaqData(
        'Can I work part-time while studying?',
        'Yes. Part-time work typically earns €900–€1,000/month, with average skilled earnings of €1,700–€1,800/month.',
      ),
      _FaqData(
        'How much money do I need to show for the visa?',
        'A minimum of €9,600/year is required, though €20,000–€25,000/year is recommended for a comfortable stay.',
      ),
      _FaqData(
        'Are scholarships available?',
        'Yes — Estonian Government Scholarships, University Scholarships, and Compatriots Scholarships, with PhD programs often funded or partially funded.',
      ),
      _FaqData(
        'Can my family come with me?',
        'Yes, a family visa is available alongside the standard student visa.',
      ),
    ];

    return _sectionShell(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stacked =
              constraints.maxWidth < 780;

          final copy = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _sectionHeader(
                eyebrow: 'QUESTIONS, ANSWERED',
                title: 'Less Guesswork, Better Decisions',
                description:
                'The details that matter most from the Estonia study guidance.',
              ),
            ],
          );

          final faqList = Column(
            children: faqs.asMap().entries.map((entry) {
              return _faqTile(
                entry.key,
                entry.value,
              );
            }).toList(),
          );

          if (stacked) {
            return Column(
              children: [
                copy,
                const SizedBox(height: 18),
                faqList,
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: copy,
              ),
              const SizedBox(width: 22),
              Expanded(
                flex: 6,
                child: faqList,
              ),
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // CONTACT
  // =========================================================

  Widget _buildContact() {
    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'GET IN TOUCH',
            title: 'Ready to Study in Estonia?',
            description:
            'Be prepared, be confident, and take the first step towards your future in Estonia.',
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: _contactUs,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _neonBlue,
                  foregroundColor: _darkBackground,
                  elevation: 0,
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(28),
                  ),
                ),
                icon: const Icon(
                  Icons.chat_bubble_rounded,
                  size: 18,
                ),
                label: const Text(
                  'Book a Consultation ↗',
                  style: TextStyle(
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),

              OutlinedButton.icon(
                onPressed: _callAgent,
                style: OutlinedButton.styleFrom(
                  foregroundColor: _primaryText,
                  side: BorderSide(
                    color:
                    _neonPurple.withOpacity(.55),
                  ),
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(28),
                  ),
                ),
                icon: const Icon(
                  Icons.call_rounded,
                  size: 18,
                ),
                label: const Text(
                  'Call ScholarshipHive',
                  style: TextStyle(
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                label: 'Instagram',
                url: _instagram,
                fallbackIcon:
                Icons.camera_alt_rounded,
              ),
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                label: 'WhatsApp',
                url: _whatsappChannel,
                fallbackIcon:
                Icons.chat_rounded,
              ),
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
                label: 'Facebook',
                url: _facebook,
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
    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeader(
            eyebrow: 'OUR OFFICES',
            title: 'Visit ScholarshipHive Edutancy',
            description:
            'Get in-person guidance from our study abroad consultants in Pakistan.',
          ),

          const SizedBox(height: 20),

          LayoutBuilder(
            builder: (context, constraints) {
              final cross =
              constraints.maxWidth >= 900
                  ? 3
                  : constraints.maxWidth >= 600
                  ? 2
                  : 1;

              final width =
                  (constraints.maxWidth -
                      ((cross - 1) * 12)) /
                      cross;

              final offices = [
                _OfficeData(
                  city: 'Lahore',
                  address: _lahoreAddress,
                  icon: Icons.location_city_rounded,
                ),
                _OfficeData(
                  city: 'Islamabad',
                  address: _islamabadAddress,
                  icon: Icons.account_balance_rounded,
                ),
                _OfficeData(
                  city: 'Minchinabad',
                  address: _minchinabadAddress,
                  icon: Icons.place_rounded,
                ),
              ];

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: offices
                    .map(
                      (office) => SizedBox(
                    width: width,
                    child: _officeCard(office),
                  ),
                )
                    .toList(),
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
      width: double.infinity,
      margin: const EdgeInsets.only(
        top: 6,
      ),
      padding: const EdgeInsets.fromLTRB(
        22,
        30,
        22,
        26,
      ),
      decoration: BoxDecoration(
        color: _isDark
            ? const Color(0xFF080C19)
            : const Color(0xFF101928),
        border: Border(
          top: BorderSide(
            color: _neonBlue.withOpacity(.18),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            'ScholarshipHive\nEdutancy',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              height: 1.02,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
            style: TextStyle(
              color: Colors.white.withOpacity(.72),
              fontSize: 14,
              height: 1.65,
            ),
          ),

          const SizedBox(height: 18),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _footerAction(
                icon: Icons.chat_rounded,
                title: 'WhatsApp',
                onTap: _contactUs,
              ),
              _footerAction(
                icon: Icons.call_rounded,
                title: _phone,
                onTap: _callAgent,
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            height: 1,
            color:
            Colors.white.withOpacity(.10),
          ),

          const SizedBox(height: 14),

          Text(
            '© ScholarshipHive Edutancy • Study Abroad, Scholarships & Visa Consultants',
            style: TextStyle(
              color: Colors.white.withOpacity(.55),
              fontSize: 12,
              height: 1.5,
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
    String? id,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        18,
      ),
      child: _glowCard(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: child,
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
      CrossAxisAlignment.start,
      children: [
        _eyebrow(eyebrow),

        const SizedBox(height: 11),

        ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: [
                _neonBlue,
                _neonPurple,
              ],
            ).createShader(bounds);
          },
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 31,
              height: 1.12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),

        if (description != null) ...[
          const SizedBox(height: 11),
          Text(
            description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 14.5,
              height: 1.65,
            ),
          ),
        ],
      ],
    );
  }

  // =========================================================
  // EYEBROW
  // =========================================================

  Widget _eyebrow(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 27,
          height: 2,
          decoration: BoxDecoration(
            color: _neonBlue,
            borderRadius:
            BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color:
                _neonBlue.withOpacity(.65),
                blurRadius: 9,
                spreadRadius: .5,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(
              color: _neonBlue,
              fontSize: 10.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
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
    Color glowColor = _neonBlue,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? .94 : .98,
        ),
        borderRadius:
        BorderRadius.circular(24),
        border: Border.all(
          color: glowColor.withOpacity(.18),
        ),
        boxShadow: [
          BoxShadow(
            color:
            glowColor.withOpacity(.06),
            blurRadius: 30,
            spreadRadius: -6,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(
              _isDark ? .20 : .05,
            ),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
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
        maxWidth: 300,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color:
        _neonBlue.withOpacity(.05),
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color:
          _neonBlue.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 11.5,
              height: 1.45,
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
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.018),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          _neonBlue.withOpacity(.13),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 47,
            height: 47,
            decoration: BoxDecoration(
              color:
              _neonBlue.withOpacity(.08),
              borderRadius:
              BorderRadius.circular(14),
              border: Border.all(
                color:
                _neonBlue.withOpacity(.22),
              ),
              boxShadow: [
                BoxShadow(
                  color:
                  _neonBlue.withOpacity(.08),
                  blurRadius: 18,
                ),
              ],
            ),
            child: Icon(
              item.icon,
              color: _neonBlue,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            item.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            item.description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13.5,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // STUDY FIELD CARD
  // =========================================================

  Widget _studyFieldCard(
      _SimpleCardData item,
      ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(20),
        color: _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.015),
        border: Border.all(
          color:
          _neonPurple.withOpacity(.14),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color:
                  _neonPurple.withOpacity(.11),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  item.icon,
                  size: 21,
                  color: _neonPurple,
                ),
              ),
              const Spacer(),
              Text(
                item.label,
                style: TextStyle(
                  color: _neonPurple,
                  fontSize: 10,
                  fontWeight:
                  FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Text(
            item.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            item.description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13.5,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // ELIGIBILITY CARD
  // =========================================================

  Widget _eligibilityCard({
    required String title,
    required List<_RowData> rows,
    required String note,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.015),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          _neonBlue.withOpacity(.13),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 14),

          ...rows.map(
                (row) => _dataRow(row),
          ),

          const SizedBox(height: 10),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color:
              _neonPurple.withOpacity(.06),
              borderRadius:
              BorderRadius.circular(13),
              border: Border.all(
                color:
                _neonPurple.withOpacity(.12),
              ),
            ),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 12.5,
                  height: 1.5,
                ),
                children: [
                  const TextSpan(
                    text: 'Note: ',
                    style: TextStyle(
                      fontWeight:
                      FontWeight.w900,
                      color: _neonPurple,
                    ),
                  ),
                  TextSpan(
                    text: note,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // INFO PANEL
  // =========================================================

  Widget _infoPanel({
    required IconData icon,
    required String title,
    required List<_RowData> rows,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.02)
            : Colors.black.withOpacity(.012),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          _neonBlue.withOpacity(.10),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: _neonBlue,
                size: 21,
              ),
              const SizedBox(width: 9),
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          ...rows.map(
                (row) => _dataRow(row),
          ),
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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.015),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          _neonPurple.withOpacity(.14),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color:
                  _neonPurple.withOpacity(.10),
                  borderRadius:
                  BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  color: _neonPurple,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          ...rows.map(
                (row) => _dataRow(
              row,
              emphasize:
              row.label ==
                  'Total average',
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
      _RowData row, {
        bool emphasize = false,
      }) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 10,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color:
            _primaryText.withOpacity(.07),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              row.label,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 12.5,
                fontWeight:
                FontWeight.w700,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 6,
            child: Text(
              row.value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: emphasize
                    ? _neonBlue
                    : _primaryText,
                fontSize: 13,
                fontWeight: emphasize
                    ? FontWeight.w900
                    : FontWeight.w800,
                height: 1.45,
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
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.015),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          _neonBlue.withOpacity(.12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment:
                Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient:
                  const LinearGradient(
                    colors: [
                      _neonBlue,
                      _neonPurple,
                    ],
                    begin:
                    Alignment.topLeft,
                    end:
                    Alignment.bottomRight,
                  ),
                ),
                child: Text(
                  step.number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                step.icon,
                color: _neonBlue,
                size: 21,
              ),
            ],
          ),

          const SizedBox(height: 15),

          Text(
            step.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 15.5,
              fontWeight:
              FontWeight.w900,
              height: 1.35,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            step.description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 12.8,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // UNIVERSITY CARD
  // =========================================================

  Widget _universityCard(
      _UniversityData university,
      ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.015),
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color:
          _neonBlue.withOpacity(.12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color:
                  _neonBlue.withOpacity(.08),
                  borderRadius:
                  BorderRadius.circular(13),
                  border: Border.all(
                    color:
                    _neonBlue.withOpacity(.18),
                  ),
                ),
                child: Icon(
                  university.icon,
                  color: _neonBlue,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  university.name,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 15,
                    height: 1.35,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                margin:
                const EdgeInsets.only(
                  top: 6,
                ),
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: _neonPurple,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  university.description,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 12.8,
                    height: 1.58,
                  ),
                ),
              ),
            ],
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
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      decoration: BoxDecoration(
        color:
        _isDark
            ? Colors.white.withOpacity(.025)
            : Colors.black.withOpacity(.015),
        borderRadius:
        BorderRadius.circular(18),
        border: Border.all(
          color:
          _neonPurple.withOpacity(.12),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor:
          Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding:
          const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 4,
          ),
          childrenPadding:
          const EdgeInsets.fromLTRB(
            15,
            0,
            15,
            15,
          ),
          iconColor: _neonBlue,
          collapsedIconColor:
          _neonPurple,
          leading: Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
              _neonPurple.withOpacity(.08),
            ),
            child: Text(
              '${index + 1}',
              style: const TextStyle(
                color: _neonPurple,
                fontSize: 12,
                fontWeight:
                FontWeight.w900,
              ),
            ),
          ),
          title: Text(
            faq.question,
            style: TextStyle(
              color: _primaryText,
              fontSize: 13.5,
              height: 1.4,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          children: [
            Align(
              alignment:
              Alignment.centerLeft,
              child: Text(
                faq.answer,
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 13,
                  height: 1.65,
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
      onTap: () => _launch(
        Uri.parse(url),
      ),
      borderRadius:
      BorderRadius.circular(15),
      child: Tooltip(
        message: label,
        child: Container(
          width: 56,
          height: 56,
          padding:
          const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color:
            Colors.white.withOpacity(.96),
            borderRadius:
            BorderRadius.circular(15),
            border: Border.all(
              color:
              _neonBlue.withOpacity(.22),
            ),
            boxShadow: [
              BoxShadow(
                color:
                _neonBlue.withOpacity(.07),
                blurRadius: 14,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius:
            BorderRadius.circular(10),
            child: Image.network(
              image,
              fit: BoxFit.contain,
              errorBuilder:
                  (context, error, stackTrace) {
                return Icon(
                  fallbackIcon,
                  color: _neonBlue,
                  size: 25,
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

                return Icon(
                  fallbackIcon,
                  color: _neonBlue,
                  size: 25,
                );
              },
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
      onTap: () => _openMap(
        office.address,
      ),
      borderRadius:
      BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color:
          _isDark
              ? Colors.white.withOpacity(.025)
              : Colors.black.withOpacity(.015),
          borderRadius:
          BorderRadius.circular(20),
          border: Border.all(
            color:
            _neonPurple.withOpacity(.12),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color:
                    _neonPurple.withOpacity(.09),
                    borderRadius:
                    BorderRadius.circular(13),
                  ),
                  child: Icon(
                    office.icon,
                    color: _neonPurple,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    office.city,
                    style: TextStyle(
                      color: _primaryText,
                      fontSize: 17,
                      fontWeight:
                      FontWeight.w900,
                    ),
                  ),
                ),
                const Icon(
                  Icons.open_in_new_rounded,
                  color: _neonBlue,
                  size: 18,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              office.address,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 12.5,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 9),

            const Text(
              'Open in Google Maps ↗',
              style: TextStyle(
                color: _neonBlue,
                fontSize: 11.5,
                fontWeight:
                FontWeight.w800,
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
      onTap: onTap,
      borderRadius:
      BorderRadius.circular(15),
      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          borderRadius:
          BorderRadius.circular(15),
          border: Border.all(
            color:
            _neonBlue.withOpacity(.18),
          ),
          color:
          Colors.white.withOpacity(.04),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: _neonBlue,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12.5,
                fontWeight:
                FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // NETWORK IMAGE
  // =========================================================

  Widget _networkImage(
      String url, {
        double? height,
        BoxFit fit = BoxFit.cover,
        BorderRadius? radius,
      }) {
    final borderRadius =
        radius ??
            BorderRadius.circular(20);

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        width: double.infinity,
        height: height,
        fit: fit,
        errorBuilder:
            (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: borderRadius,
              border: Border.all(
                color:
                _neonBlue.withOpacity(.24),
              ),
            ),
            child: const Center(
              child: Icon(
                Icons
                    .image_not_supported_outlined,
                color: _neonBlue,
                size: 44,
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
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: borderRadius,
            ),
            child: const Center(
              child: CircularProgressIndicator(
                color: _neonBlue,
                strokeWidth: 2,
              ),
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // SCROLL HELPER
  // =========================================================

  void _scrollTo(int unused) {
    // Kept intentionally simple because the whole page is
    // inside a SingleChildScrollView and the primary action
    // already points users toward the content naturally.
    _contactUs();
  }
}

// =========================================================
// FEATURE DATA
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

// =========================================================
// SIMPLE CARD DATA
// =========================================================

class _SimpleCardData {
  final String label;
  final IconData icon;
  final String title;
  final String description;

  const _SimpleCardData({
    required this.label,
    required this.icon,
    required this.title,
    required this.description,
  });
}

// =========================================================
// ROW DATA
// =========================================================

class _RowData {
  final String label;
  final String value;

  const _RowData(
      this.label,
      this.value,
      );
}

// =========================================================
// PROCESS DATA
// =========================================================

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

// =========================================================
// UNIVERSITY DATA
// =========================================================

class _UniversityData {
  final String name;
  final String description;
  final IconData icon;

  const _UniversityData(
      this.name,
      this.description,
      this.icon,
      );
}

// =========================================================
// FAQ DATA
// =========================================================

class _FaqData {
  final String question;
  final String answer;

  const _FaqData(
      this.question,
      this.answer,
      );
}

// =========================================================
// OFFICE DATA
// =========================================================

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

class _NeonBackground extends StatefulWidget {
  const _NeonBackground();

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

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        seconds: 12,
      ),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _NeonPainter(
              progress: _controller.value,
            ),
            child: const SizedBox.expand(),
          );
        },
      ),
    );
  }
}

// =========================================================
// NEON PAINTER
// =========================================================

class _NeonPainter extends CustomPainter {
  final double progress;

  _NeonPainter({
    required this.progress,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final paint = Paint();

    // -------------------------------------------------------
    // GLASSY BACKGROUND GLOWS
    // -------------------------------------------------------

    final blueGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          _neonBlue.withOpacity(.065),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .15,
            size.height * .17,
          ),
          radius: size.width * .42,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .15,
        size.height * .17,
      ),
      size.width * .42,
      blueGlow,
    );

    final purpleGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          _neonPurple.withOpacity(.055),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .9,
            size.height * .58,
          ),
          radius: size.width * .46,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .9,
        size.height * .58,
      ),
      size.width * .46,
      purpleGlow,
    );

    // -------------------------------------------------------
    // GRID
    // -------------------------------------------------------

    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = .6
      ..color = _neonBlue.withOpacity(.035);

    const double gridSize = 46;

    for (
    double x = 0;
    x <= size.width;
    x += gridSize
    ) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (
    double y = 0;
    y <= size.height;
    y += gridSize
    ) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }

    // -------------------------------------------------------
    // MOVING DOTS
    // -------------------------------------------------------

    paint.style = PaintingStyle.fill;

    for (int i = 0; i < 85; i++) {
      final baseX =
          ((i * 47) % 1000) / 1000;
      final baseY =
          ((i * 89) % 1000) / 1000;

      final phase =
          (i % 17) / 17;

      final wave =
          math.sin(
            (progress * math.pi * 2) +
                phase * math.pi * 2,
          ) *
              8;

      final x =
          baseX * size.width + wave;

      final y =
          baseY * size.height -
              (progress * 18 * ((i % 4) + 1));

      final wrappedY =
      y % size.height < 0
          ? y % size.height +
          size.height
          : y % size.height;

      final radius =
          0.55 + ((i % 4) * .18);

      final useBlue = i.isEven;

      paint.color = (useBlue
          ? _neonBlue
          : _neonPurple)
          .withOpacity(
        .16 + ((i % 3) * .06),
      );

      canvas.drawCircle(
        Offset(
          x % size.width,
          wrappedY,
        ),
        radius,
        paint,
      );
    }

    // -------------------------------------------------------
    // SOFT HORIZONTAL LINES
    // -------------------------------------------------------

    paint
      ..strokeWidth = 1
      ..color = _neonPurple.withOpacity(.035);

    for (int i = 0; i < 6; i++) {
      final y =
          size.height *
              ((i + 1) / 7);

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
      covariant _NeonPainter oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress;
  }
}