import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

const Color _neonBlue = Color(0xFF00E5FF);
const Color _neonPurple = Color(0xFF8B5CF6);
const Color _neonRed = Color(0xFFFF375F);

const Color _darkBackground = Color(0xFF050816);
const Color _darkCard = Color(0xFF0D1326);
const Color _darkSecondary = Color(0xFFB9C7DE);
const Color _darkWhite = Color(0xFFF7FBFF);

const Color _lightBackground = Color(0xFFF4F8FC);
const Color _lightCard = Color(0xFFFFFFFF);
const Color _lightSecondary = Color(0xFF5D6B82);
const Color _lightText = Color(0xFF12213A);

const String _heroImage =
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/sd.png';

const String _instagramImage =
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png';

const String _whatsappImage =
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png';

const String _facebookImage =
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png';

const String _whatsappChannel =
    'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

const String _instagramUrl =
    'https://www.instagram.com/scholarshiphiveedutancy/';

const String _facebookUrl =
    'https://www.facebook.com/AbdulWahabTBO/';

const String _phone = '+923111101421';

class ScholarshipsInItalyScreen extends StatefulWidget {
  const ScholarshipsInItalyScreen({super.key});

  @override
  State<ScholarshipsInItalyScreen> createState() =>
      _ScholarshipsInItalyScreenState();
}

class _ScholarshipsInItalyScreenState
    extends State<ScholarshipsInItalyScreen> {
  final GlobalKey _admissionKey = GlobalKey();

  bool get _isDark =>
      ThemeController.themeMode.value == ThemeMode.dark;

  Color get _background =>
      _isDark ? _darkBackground : _lightBackground;

  Color get _cardColor =>
      _isDark ? _darkCard : _lightCard;

  Color get _primaryText =>
      _isDark ? _darkWhite : _lightText;

  Color get _secondaryText =>
      _isDark ? _darkSecondary : _lightSecondary;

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
            currentPage: 'Scholarships in Italy',
          ),

          appBar: AppBar(
            backgroundColor:
            isDark ? _darkBackground : _lightBackground,
            elevation: 0,

            title: Text(
              'Scholarships in Italy',
              style: TextStyle(
                color: isDark ? _darkWhite : _lightText,
                fontWeight: FontWeight.w800,
              ),
            ),

            iconTheme: IconThemeData(
              color: isDark ? _darkWhite : _lightText,
            ),

            actions: [
              IconButton(
                onPressed: ThemeController.toggleTheme,
                tooltip: isDark
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                icon: AnimatedSwitcher(
                  duration:
                  const Duration(milliseconds: 300),
                  child: Icon(
                    isDark
                        ? Icons.light_mode
                        : Icons.dark_mode,
                    key: ValueKey(isDark),
                    color:
                    isDark ? _neonBlue : _neonPurple,
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
          ),

          body: Stack(
            children: [
              const Positioned.fill(
                child: _NeonBackground(),
              ),

              Positioned.fill(
                child: Container(
                  color: _background.withOpacity(
                    isDark ? 0.78 : 0.92,
                  ),
                ),
              ),

              SafeArea(
                child: SingleChildScrollView(
                  physics:
                  const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      _buildHero(),
                      _buildWhyItaly(),
                      _buildAdmissionUpdates(),
                      _buildScholarshipOverview(),
                      _buildBenefits(),
                      _buildWhoCanApply(),
                      _buildCta(),
                      _buildContact(),
                      _buildOffices(),
                      _buildFooter(),
                      const SizedBox(height: 110),
                    ],
                  ),
                ),
              ),
            ],
          ),

          floatingActionButton:
          FloatingActionButton.extended(
            onPressed: () =>
                _openUrl(_whatsappChannel),
            backgroundColor: _neonRed,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.chat_rounded),
            label: const Text(
              'WhatsApp',
              style: TextStyle(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _sectionShell({
    required Widget child,
    EdgeInsetsGeometry padding =
    const EdgeInsets.fromLTRB(
      18,
      34,
      18,
      34,
    ),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints:
          const BoxConstraints(maxWidth: 1250),
          child: child,
        ),
      ),
    );
  }

  Widget _buildHero() {
    return _sectionShell(
      padding: const EdgeInsets.fromLTRB(
        18,
        26,
        18,
        36,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 860;

          final Widget textContent = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _topLabel(
                icon: Icons.school_rounded,
                text: 'SCHOLARSHIPS IN ITALY',
                accent: _neonBlue,
              ),

              const SizedBox(height: 18),

              Text(
                'Study in Italy',
                style: TextStyle(
                  color: _primaryText,
                  fontSize: wide ? 58 : 42,
                  height: 0.98,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.8,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Scholarships',
                style: TextStyle(
                  color: _neonRed,
                  fontSize: wide ? 58 : 42,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.8,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Explore scholarships in Italy with '
                    'ScholarshipHive Edutancy and get expert '
                    'help with admissions, applications, '
                    'documents, and study visas.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 17,
                  height: 1.65,
                ),
              ),

              const SizedBox(height: 24),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _gradientButton(
                    text: 'Apply on WhatsApp',
                    icon: Icons.chat_rounded,
                    onTap: () =>
                        _openUrl(_whatsappChannel),
                  ),
                  _outlineButton(
                    text: 'View Admissions',
                    icon:
                    Icons.arrow_downward_rounded,
                    onTap: _scrollToAdmissions,
                  ),
                ],
              ),

              const SizedBox(height: 28),

              Container(
                padding:
                const EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: _neonBlue.withOpacity(
                        isDarkBorderOpacity(),
                      ),
                    ),
                  ),
                ),
                child: const Wrap(
                  spacing: 30,
                  runSpacing: 18,
                  children: [
                    _InfoStat(
                      title: '64+',
                      subtitle:
                      'universities listed',
                    ),
                    _InfoStat(
                      title: 'Bachelor’s',
                      subtitle:
                      'Master’s · PhD',
                    ),
                    _InfoStat(
                      title: 'Italy',
                      subtitle:
                      'European education',
                    ),
                  ],
                ),
              ),
            ],
          );

          final Widget image = _heroImageCard();

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 11,
                  child: textContent,
                ),
                const SizedBox(width: 38),
                Expanded(
                  flex: 9,
                  child: image,
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              textContent,
              const SizedBox(height: 30),
              image,
            ],
          );
        },
      ),
    );
  }

  double isDarkBorderOpacity() {
    return _isDark ? 0.16 : 0.20;
  }

  Widget _heroImageCard() {
    return TweenAnimationBuilder<double>(
      duration:
      const Duration(milliseconds: 900),
      tween: Tween<double>(
        begin: 0.92,
        end: 1,
      ),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius:
          BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: _neonBlue.withOpacity(
                _isDark ? 0.16 : 0.10,
              ),
              blurRadius: 34,
              spreadRadius: 3,
            ),
            BoxShadow(
              color: _neonPurple.withOpacity(
                _isDark ? 0.10 : 0.06,
              ),
              blurRadius: 50,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius:
          BorderRadius.circular(34),
          child: AspectRatio(
            aspectRatio: 1.05,
            child: Image.network(
              _heroImage,
              fit: BoxFit.cover,
              loadingBuilder: (
                  context,
                  child,
                  loadingProgress,
                  ) {
                if (loadingProgress == null) {
                  return child;
                }

                return Container(
                  color: _cardColor,
                  alignment: Alignment.center,
                  child:
                  const CircularProgressIndicator(
                    color: _neonBlue,
                  ),
                );
              },
              errorBuilder: (
                  context,
                  error,
                  stackTrace,
                  ) {
                return Container(
                  color: _cardColor,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons
                        .image_not_supported_outlined,
                    size: 60,
                    color: _secondaryText,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWhyItaly() {
    final List<_FeatureData> data = [
      _FeatureData(
        icon: '🏛️',
        title: 'Historic Universities',
        text:
        'Home to some of the world’s oldest '
            'and most prestigious institutions.',
        accent: _neonBlue,
      ),
      _FeatureData(
        icon: '🎓',
        title: 'Top Global Rankings',
        text:
        'Access to highly regarded universities '
            'across major fields of study.',
        accent: _neonPurple,
      ),
      _FeatureData(
        icon: '🌍',
        title: 'Open to International Students',
        text:
        'Scholarship opportunities and guidance '
            'for international applicants.',
        accent: const Color(0xFF22C55E),
      ),
      _FeatureData(
        icon: '🎨',
        title: 'Rich Culture & Lifestyle',
        text:
        'Experience Italy’s culture, cuisine, '
            'cities, and landscapes while studying.',
        accent: _neonRed,
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            eyebrow: 'WHY ITALY',
            title:
            'Why choose Italy for higher education',
            description:
            'Italy offers high-quality education '
                'across many fields while giving '
                'international students an opportunity '
                'to experience Italian culture and life.',
          ),

          const SizedBox(height: 26),

          LayoutBuilder(
            builder: (context, constraints) {
              final double width =
              constraints.maxWidth >= 1050
                  ? (constraints.maxWidth - 42) / 4
                  : constraints.maxWidth >= 700
                  ? (constraints.maxWidth - 14) /
                  2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: data.map((item) {
                  return SizedBox(
                    width: width,
                    child: _featureCard(item),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAdmissionUpdates() {
    return Container(
      key: _admissionKey,
      child: _sectionShell(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeading(
              eyebrow: 'ADMISSIONS',
              title: 'Daily admission updates',
              description:
              'Application links, fees, and CGPA '
                  'requirements for Italian universities '
                  'listed in the source page.',
            ),

            const SizedBox(height: 22),

            Container(
              decoration: BoxDecoration(
                color: _cardColor.withOpacity(
                  _isDark ? 0.95 : 0.97,
                ),
                borderRadius:
                BorderRadius.circular(24),
                border: Border.all(
                  color: _neonBlue.withOpacity(0.16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(
                      _isDark ? 0.24 : 0.07,
                    ),
                    blurRadius: 25,
                    offset:
                    const Offset(0, 12),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius:
                BorderRadius.circular(24),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _neonBlue.withOpacity(
                              _isDark
                                  ? 0.12
                                  : 0.08,
                            ),
                            _neonPurple.withOpacity(
                              _isDark
                                  ? 0.10
                                  : 0.05,
                            ),
                          ],
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding:
                            const EdgeInsets.all(
                              10,
                            ),
                            decoration: BoxDecoration(
                              color: _neonBlue
                                  .withOpacity(
                                0.12,
                              ),
                              borderRadius:
                              BorderRadius.circular(
                                12,
                              ),
                            ),
                            child: const Icon(
                              Icons
                                  .update_rounded,
                              color: _neonBlue,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Italian University Admission List',
                              style: TextStyle(
                                color: _primaryText,
                                fontSize: 18,
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    _buildAdmissionsTable(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdmissionsTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(12),
      child: DataTable(
        headingRowHeight: 56,
        dataRowMinHeight: 68,
        dataRowMaxHeight: 100,
        columnSpacing: 24,
        horizontalMargin: 14,
        dividerThickness: 0.5,

        headingTextStyle: TextStyle(
          color: _primaryText,
          fontWeight: FontWeight.w900,
          fontSize: 13,
        ),

        dataTextStyle: TextStyle(
          color: _secondaryText,
          fontSize: 12.5,
          height: 1.35,
        ),

        columns: const [
          DataColumn(
            label: Text('#'),
          ),
          DataColumn(
            label: Text('UNIVERSITY'),
          ),
          DataColumn(
            label: Text('APPLICATION LINK'),
          ),
          DataColumn(
            label: Text('APPLICATION FEE'),
          ),
          DataColumn(
            label: Text('CGPA REQUIREMENT'),
          ),
        ],

        rows: List.generate(
          _admissions.length,
              (index) {
            final item = _admissions[index];

            return DataRow(
              cells: [
                DataCell(
                  Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: _neonBlue,
                      fontWeight:
                      FontWeight.w800,
                    ),
                  ),
                ),

                DataCell(
                  SizedBox(
                    width: 285,
                    child: Text(
                      item.university,
                      style: TextStyle(
                        color: _primaryText,
                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                DataCell(
                  item.url == null
                      ? SizedBox(
                    width: 290,
                    child: Text(
                      item
                          .applicationText,
                    ),
                  )
                      : InkWell(
                    onTap: () =>
                        _openUrl(item.url!),
                    borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
                    child: Container(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 12,
                        vertical: 9,
                      ),
                      decoration:
                      BoxDecoration(
                        color: _neonBlue
                            .withOpacity(
                          0.10,
                        ),
                        borderRadius:
                        BorderRadius.circular(
                          10,
                        ),
                        border: Border.all(
                          color:
                          _neonBlue
                              .withOpacity(
                            0.30,
                          ),
                        ),
                      ),
                      child: const Text(
                        'Apply Now ↗',
                        style: TextStyle(
                          color: _neonBlue,
                          fontWeight:
                          FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),

                DataCell(
                  SizedBox(
                    width: 150,
                    child: Text(item.fee),
                  ),
                ),

                DataCell(
                  SizedBox(
                    width: 290,
                    child: Text(item.cgpa),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildScholarshipOverview() {
    final List<_OverviewData> data = [
      _OverviewData(
        label: 'SCHOLARSHIPS IN ITALY',
        value: 'Scholarships in Italy',
        icon: Icons.school_rounded,
      ),
      _OverviewData(
        label: 'COVERAGE',
        value:
        'Tuition, living allowance & travel support '
            '(varies by program)',
        icon:
        Icons.account_balance_wallet_rounded,
      ),
      _OverviewData(
        label: 'NATIONALITY',
        value:
        'Open to international students',
        icon: Icons.public_rounded,
      ),
      _OverviewData(
        label: 'DEGREE LEVEL',
        value:
        'Bachelor’s, Master’s & PhD',
        icon:
        Icons.workspace_premium_rounded,
      ),
      _OverviewData(
        label: 'DURATION',
        value: 'Varies by program',
        icon: Icons.schedule_rounded,
      ),
      _OverviewData(
        label: 'UNIVERSITY',
        value:
        'Multiple Italian universities',
        icon:
        Icons.account_balance_rounded,
      ),
      _OverviewData(
        label: 'HOST COUNTRY',
        value: 'Italy',
        icon: Icons.location_on_rounded,
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            eyebrow: 'OVERVIEW',
            title:
            'Scholarships in Italy Key Information',
            description:
            'Explore key information including '
                'coverage, degree levels, duration, '
                'university options, and country.',
          ),

          const SizedBox(height: 24),

          LayoutBuilder(
            builder: (context, constraints) {
              final double width =
              constraints.maxWidth >= 1000
                  ? (constraints.maxWidth - 28) / 3
                  : constraints.maxWidth >= 650
                  ? (constraints.maxWidth - 14) /
                  2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: data.map((item) {
                  return SizedBox(
                    width: width,
                    child: _overviewCard(item),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBenefits() {
    final List<_BenefitData> data = [
      _BenefitData(
        number: '01',
        icon: '€',
        title: 'Full Tuition Coverage',
        text:
        'Some eligible scholarship programs '
            'may cover tuition and enrollment fees.',
      ),
      _BenefitData(
        number: '02',
        icon: '€',
        title: 'Monthly Living Support',
        text:
        'Some programs provide financial '
            'support toward everyday living costs.',
      ),
      _BenefitData(
        number: '03',
        icon: '✈',
        title: 'Travel Support',
        text:
        'Selected scholarship programs may '
            'provide support connected to travel.',
      ),
      _BenefitData(
        number: '04',
        icon: '+',
        title: 'Health Insurance',
        text:
        'Depending on the scholarship, eligible '
            'students may receive health coverage.',
      ),
      _BenefitData(
        number: '05',
        icon: '⌂',
        title: 'Accommodation Support',
        text:
        'Some scholarships can provide '
            'assistance with accommodation and housing.',
      ),
      _BenefitData(
        number: '06',
        icon: '✓',
        title: 'Visa Guidance',
        text:
        'Get support with documentation and '
            'the study visa application process.',
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            eyebrow: 'BENEFITS',
            title:
            'Benefits of Scholarships in Italy',
            description:
            'Scholarships can provide important '
                'financial and academic support during '
                'your studies in Italy.',
          ),

          const SizedBox(height: 24),

          LayoutBuilder(
            builder: (context, constraints) {
              final double width =
              constraints.maxWidth >= 1050
                  ? (constraints.maxWidth - 28) / 3
                  : constraints.maxWidth >= 700
                  ? (constraints.maxWidth - 14) /
                  2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: data.map((item) {
                  return SizedBox(
                    width: width,
                    child: _benefitCard(item),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWhoCanApply() {
    final List<_FeatureData> data = [
      _FeatureData(
        icon: '🎓',
        title: 'Study Applicants',
        text:
        'Students looking for Bachelor’s, '
            'Master’s, or PhD opportunities in Italy.',
        accent: _neonBlue,
      ),
      _FeatureData(
        icon: '🌍',
        title: 'International Students',
        text:
        'The page provides scholarship guidance '
            'for international applicants.',
        accent: _neonRed,
      ),
      _FeatureData(
        icon: '💼',
        title: 'Working Professionals',
        text:
        'Professionals pursuing further education '
            'can explore suitable degree options.',
        accent: const Color(0xFF22C55E),
      ),
      _FeatureData(
        icon: '🔬',
        title: 'PhD & Research Scholars',
        text:
        'Research-focused students can explore '
            'PhD and scholarship opportunities.',
        accent: _neonPurple,
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            eyebrow: 'WHO CAN APPLY',
            title:
            'Designed for different student profiles',
            description:
            'Explore scholarship pathways according '
                'to your academic and professional goals.',
          ),

          const SizedBox(height: 24),

          LayoutBuilder(
            builder: (context, constraints) {
              final double width =
              constraints.maxWidth >= 1050
                  ? (constraints.maxWidth - 42) / 4
                  : constraints.maxWidth >= 700
                  ? (constraints.maxWidth - 14) /
                  2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: data.map((item) {
                  return SizedBox(
                    width: width,
                    child: _featureCard(item),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCta() {
    return _sectionShell(
      padding: const EdgeInsets.fromLTRB(
        18,
        22,
        18,
        38,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          borderRadius:
          BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [
              _neonBlue.withOpacity(
                _isDark ? 0.16 : 0.11,
              ),
              _neonPurple.withOpacity(
                _isDark ? 0.15 : 0.09,
              ),
              _neonRed.withOpacity(
                _isDark ? 0.10 : 0.07,
              ),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: _neonBlue.withOpacity(0.25),
          ),
          boxShadow: [
            BoxShadow(
              color: _neonBlue.withOpacity(0.10),
              blurRadius: 30,
              spreadRadius: 2,
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool wide =
                constraints.maxWidth >= 760;

            final Widget content = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Ready to start your Italy scholarship journey?',
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: wide ? 31 : 25,
                    height: 1.15,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Contact ScholarshipHive Edutancy '
                      'for scholarship applications, '
                      'university admissions, documents, '
                      'and study visa guidance.',
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
              ],
            );

            final Widget button =
            _gradientButton(
              text: 'Apply Now On WhatsApp',
              icon: Icons.chat_rounded,
              onTap: () =>
                  _openUrl(_whatsappChannel),
            );

            if (wide) {
              return Row(
                children: [
                  Expanded(child: content),
                  const SizedBox(width: 25),
                  button,
                ],
              );
            }

            return Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                content,
                const SizedBox(height: 20),
                button,
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildContact() {
    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            eyebrow: 'CONTACT',
            title: 'ScholarshipHive Edutancy',
            description:
            'Connect with us for scholarship '
                'applications, university admissions, '
                'documents, and student visa guidance.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final double width =
              constraints.maxWidth >= 950
                  ? (constraints.maxWidth - 28) / 3
                  : constraints.maxWidth >= 650
                  ? (constraints.maxWidth - 14) /
                  2
                  : constraints.maxWidth;

              final List<Widget> cards = [
                _socialCard(
                  title: 'Instagram',
                  subtitle:
                  'scholarshiphiveedutancy',
                  icon: Icons.camera_alt_outlined,
                  imageUrl: _instagramImage,
                  onTap: () =>
                      _openUrl(_instagramUrl),
                  accent: _neonPurple,
                ),
                _socialCard(
                  title: 'WhatsApp',
                  subtitle:
                  'Apply & chat with us',
                  icon: Icons.chat_rounded,
                  imageUrl: _whatsappImage,
                  onTap: () =>
                      _openUrl(_whatsappChannel),
                  accent:
                  const Color(0xFF22C55E),
                ),
                _socialCard(
                  title: 'Facebook',
                  subtitle:
                  'ScholarshipHive Edutancy',
                  icon: Icons.facebook,
                  imageUrl: _facebookImage,
                  onTap: () =>
                      _openUrl(_facebookUrl),
                  accent: _neonBlue,
                ),
              ];

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: cards.map((card) {
                  return SizedBox(
                    width: width,
                    child: card,
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 14),

          _contactRow(
            icon: Icons.phone_rounded,
            title: 'Phone / WhatsApp',
            subtitle: _phone,
            onTap: () =>
                _openUrl('tel:$_phone'),
          ),
        ],
      ),
    );
  }

  Widget _buildOffices() {
    final List<_OfficeData> offices = [
      _OfficeData(
        title: 'Lahore Office',
        address:
        '4, Block R, 3 Khayaban-e-Firdousi, '
            'Block R3 Block R 3 Phase 2 Johar Town, '
            'Lahore, 54782, Pakistan',
        mapUrl:
        'https://www.google.com/maps/search/?api=1&query=4%20Block%20R%203%20Khayaban-e-Firdousi%20Johar%20Town%20Lahore%20Pakistan',
      ),
      _OfficeData(
        title: 'Islamabad Office',
        address:
        '2- P3CF+4CM Islamabad, Pakistan',
        mapUrl:
        'https://www.google.com/maps/search/?api=1&query=P3CF%2B4CM%20Islamabad%2C%20Pakistan',
      ),
      _OfficeData(
        title: 'Minchinabad Office',
        address:
        '3- 5H68+WMC Minchinabad, Pakistan',
        mapUrl:
        'https://www.google.com/maps/search/?api=1&query=5H68%2BWMC%20Minchinabad%2C%20Pakistan',
      ),
    ];

    return _sectionShell(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionHeading(
            eyebrow: 'OUR OFFICES',
            title: 'Visit ScholarshipHive',
            description:
            'Visit our office locations for student '
                'consultation and guidance.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (context, constraints) {
              final double width =
              constraints.maxWidth >= 1050
                  ? (constraints.maxWidth - 28) / 3
                  : constraints.maxWidth >= 700
                  ? (constraints.maxWidth - 14) /
                  2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: offices.map((office) {
                  return SizedBox(
                    width: width,
                    child: _officeCard(office),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return _sectionShell(
      padding: const EdgeInsets.fromLTRB(
        18,
        25,
        18,
        30,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _cardColor.withOpacity(
            _isDark ? 0.92 : 0.96,
          ),
          borderRadius:
          BorderRadius.circular(24),
          border: Border.all(
            color:
            _neonPurple.withOpacity(0.12),
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool wide =
                constraints.maxWidth >= 900;

            final Widget brand = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'ScholarshipHive Edutancy',
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 22,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Study Abroad, Scholarships & Visa Consultants',
                  style: TextStyle(
                    color: _secondaryText,
                    height: 1.5,
                  ),
                ),
              ],
            );

            final Widget explore = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Explore',
                  style: TextStyle(
                    color: _primaryText,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                _footerLink(
                  'Home',
                  Icons.home_rounded,
                      () {
                    Navigator.of(context)
                        .popUntil(
                          (route) => route.isFirst,
                    );
                  },
                ),
                _footerLink(
                  'Scholarships in Italy',
                  Icons.school_rounded,
                      () {},
                ),
              ],
            );

            final Widget services =
            Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Services',
                  style: TextStyle(
                    color: _primaryText,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                _footerLink(
                  'Study Visa',
                  Icons.flight_takeoff_rounded,
                      () {},
                ),
                _footerLink(
                  'Scholarship Applications',
                  Icons.menu_book_rounded,
                      () {},
                ),
                _footerLink(
                  'IELTS Training',
                  Icons.language_rounded,
                      () {},
                ),
              ],
            );

            if (wide) {
              return Row(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Expanded(child: brand),
                  const SizedBox(width: 30),
                  Expanded(child: explore),
                  const SizedBox(width: 30),
                  Expanded(child: services),
                ],
              );
            }

            return Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                brand,
                const SizedBox(height: 24),
                explore,
                const SizedBox(height: 24),
                services,
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _sectionHeading({
    required String eyebrow,
    required String title,
    required String description,
  }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 34,
              height: 3,
              decoration: BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    _neonBlue,
                    _neonPurple,
                  ],
                ),
                borderRadius:
                BorderRadius.circular(50),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              eyebrow,
              style: const TextStyle(
                color: _neonBlue,
                fontWeight:
                FontWeight.w900,
                fontSize: 12,
                letterSpacing: 1.7,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          title,
          style: TextStyle(
            color: _primaryText,
            fontSize: 30,
            height: 1.15,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          description,
          style: TextStyle(
            color: _secondaryText,
            fontSize: 15,
            height: 1.65,
          ),
        ),
      ],
    );
  }

  Widget _topLabel({
    required IconData icon,
    required String text,
    required Color accent,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.10),
            borderRadius:
            BorderRadius.circular(10),
            border: Border.all(
              color: accent.withOpacity(0.20),
            ),
          ),
          child: Icon(
            icon,
            size: 17,
            color: accent,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: accent,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _featureCard(
      _FeatureData item,
      ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? 0.94 : 0.98,
        ),
        borderRadius:
        BorderRadius.circular(24),
        border: Border.all(
          color: item.accent.withOpacity(
            0.14,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: item.accent.withOpacity(
              _isDark ? 0.055 : 0.03,
            ),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            item.icon,
            style:
            const TextStyle(fontSize: 32),
          ),

          const SizedBox(height: 16),

          Text(
            item.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 18,
              fontWeight:
              FontWeight.w900,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            item.text,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 14,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }

  Widget _overviewCard(
      _OverviewData item,
      ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? 0.94 : 0.97,
        ),
        borderRadius:
        BorderRadius.circular(22),
        border: Border.all(
          color: _neonBlue.withOpacity(0.14),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              _isDark ? 0.16 : 0.045,
            ),
            blurRadius: 18,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: _neonBlue.withOpacity(
                0.10,
              ),
              borderRadius:
              BorderRadius.circular(13),
            ),
            child: Icon(
              item.icon,
              color: _neonBlue,
              size: 22,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: const TextStyle(
                    color: _neonBlue,
                    fontSize: 10,
                    fontWeight:
                    FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  item.value,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 14,
                    height: 1.45,
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _benefitCard(
      _BenefitData item,
      ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? 0.94 : 0.98,
        ),
        borderRadius:
        BorderRadius.circular(24),
        border: Border.all(
          color: _neonPurple.withOpacity(
            0.14,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: _neonPurple.withOpacity(
              _isDark ? 0.055 : 0.03,
            ),
            blurRadius: 25,
            offset: const Offset(0, 11),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  _neonPurple.withOpacity(
                    0.16,
                  ),
                  _neonBlue.withOpacity(0.08),
                ],
              ),
              border: Border.all(
                color: _neonPurple.withOpacity(
                  0.22,
                ),
              ),
            ),
            child: Text(
              item.icon,
              style: const TextStyle(
                color: _neonPurple,
                fontSize: 23,
                fontWeight:
                FontWeight.w900,
              ),
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  item.number,
                  style: const TextStyle(
                    color: _neonBlue,
                    fontSize: 10,
                    fontWeight:
                    FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  item.title,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 17,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  item.text,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _gradientButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
        BorderRadius.circular(18),
        child: Ink(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(18),
            gradient:
            const LinearGradient(
              colors: [
                _neonBlue,
                _neonPurple,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: _neonBlue.withOpacity(
                  0.20,
                ),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(width: 9),
              Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _outlineButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(
        icon,
        size: 18,
        color: _primaryText,
      ),
      label: Text(
        text,
        style: TextStyle(
          color: _primaryText,
          fontWeight:
          FontWeight.w800,
        ),
      ),
      style:
      OutlinedButton.styleFrom(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),
        side: BorderSide(
          color: _neonBlue.withOpacity(
            0.24,
          ),
        ),
        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(18),
        ),
      ),
    );
  }

  Widget _socialCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required String imageUrl,
    required VoidCallback onTap,
    required Color accent,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
      BorderRadius.circular(22),
      child: Ink(
        decoration: BoxDecoration(
          color: _cardColor.withOpacity(
            _isDark ? 0.94 : 0.98,
          ),
          borderRadius:
          BorderRadius.circular(22),
          border: Border.all(
            color: accent.withOpacity(
              0.15,
            ),
          ),
        ),
        child: Padding(
          padding:
          const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius:
                BorderRadius.circular(
                  16,
                ),
                child: SizedBox(
                  width: 66,
                  height: 66,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return Container(
                        color:
                        accent.withOpacity(
                          0.08,
                        ),
                        alignment:
                        Alignment.center,
                        child: Icon(
                          icon,
                          color: accent,
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: _primaryText,
                        fontWeight:
                        FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      subtitle,
                      style: TextStyle(
                        color:
                        _secondaryText,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                Icons
                    .arrow_outward_rounded,
                color: accent,
                size: 19,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _contactRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
      BorderRadius.circular(20),
      child: Ink(
        width: double.infinity,
        padding:
        const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _cardColor.withOpacity(
            _isDark ? 0.94 : 0.98,
          ),
          borderRadius:
          BorderRadius.circular(20),
          border: Border.all(
            color: _neonBlue.withOpacity(
              0.13,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding:
              const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _neonBlue.withOpacity(
                  0.10,
                ),
                borderRadius:
                BorderRadius.circular(
                  14,
                ),
              ),
              child: Icon(
                icon,
                color: _neonBlue,
              ),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: _primaryText,
                      fontWeight:
                      FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color:
                      _secondaryText,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons
                  .arrow_forward_ios_rounded,
              size: 17,
              color: _neonBlue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _officeCard(
      _OfficeData office,
      ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? 0.94 : 0.98,
        ),
        borderRadius:
        BorderRadius.circular(22),
        border: Border.all(
          color:
          _neonPurple.withOpacity(
            0.13,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            padding:
            const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: _neonPurple
                  .withOpacity(0.10),
              borderRadius:
              BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.location_on_rounded,
              color: _neonPurple,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            office.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 17,
              fontWeight:
              FontWeight.w900,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            office.address,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13.5,
              height: 1.55,
            ),
          ),

          const SizedBox(height: 16),

          InkWell(
            onTap: () =>
                _openUrl(office.mapUrl),
            borderRadius:
            BorderRadius.circular(12),
            child: Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 9,
              ),
              decoration: BoxDecoration(
                color: _neonPurple
                    .withOpacity(0.08),
                borderRadius:
                BorderRadius.circular(
                  12,
                ),
                border: Border.all(
                  color: _neonPurple
                      .withOpacity(0.18),
                ),
              ),
              child: const Row(
                mainAxisSize:
                MainAxisSize.min,
                children: [
                  Icon(
                    Icons.map_rounded,
                    color: _neonPurple,
                    size: 18,
                  ),
                  SizedBox(width: 7),
                  Text(
                    'Maps ↗',
                    style: TextStyle(
                      color: _neonPurple,
                      fontWeight:
                      FontWeight.w800,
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

  Widget _footerLink(
      String label,
      IconData icon,
      VoidCallback onTap,
      ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding:
        const EdgeInsets.symmetric(
          vertical: 7,
        ),
        child: Row(
          mainAxisSize:
          MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: _neonBlue,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _scrollToAdmissions() {
    final BuildContext? targetContext =
        _admissionKey.currentContext;

    if (targetContext == null) {
      return;
    }

    Scrollable.ensureVisible(
      targetContext,
      duration:
      const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      alignment: 0.08,
    );
  }

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    try {
      final bool launched =
      await launchUrl(
        uri,
        mode:
        LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              'Could not open this link.',
            ),
          ),
        );
      }
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Could not open this link.',
          ),
        ),
      );
    }
  }
}

class _InfoStat extends StatelessWidget {
  final String title;
  final String subtitle;

  const _InfoStat({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(
      BuildContext context,
      ) {
    final bool isDark =
        ThemeController.themeMode.value ==
            ThemeMode.dark;

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 48,
          child: Divider(
            color: _neonBlue,
            thickness: 2,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          style: const TextStyle(
            color: _neonBlue,
            fontWeight:
            FontWeight.w900,
            fontSize: 15,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          subtitle,
          style: TextStyle(
            color: isDark
                ? _darkSecondary
                : _lightSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _FeatureData {
  final String icon;
  final String title;
  final String text;
  final Color accent;

  const _FeatureData({
    required this.icon,
    required this.title,
    required this.text,
    required this.accent,
  });
}

class _OverviewData {
  final String label;
  final String value;
  final IconData icon;

  const _OverviewData({
    required this.label,
    required this.value,
    required this.icon,
  });
}

class _BenefitData {
  final String number;
  final String icon;
  final String title;
  final String text;

  const _BenefitData({
    required this.number,
    required this.icon,
    required this.title,
    required this.text,
  });
}

class _OfficeData {
  final String title;
  final String address;
  final String mapUrl;

  const _OfficeData({
    required this.title,
    required this.address,
    required this.mapUrl,
  });
}

class _AdmissionData {
  final String university;
  final String applicationText;
  final String? url;
  final String fee;
  final String cgpa;

  const _AdmissionData({
    required this.university,
    required this.applicationText,
    required this.url,
    required this.fee,
    required this.cgpa,
  });
}

const List<_AdmissionData> _admissions = [
  _AdmissionData(
    university: 'Politecnico di Milano',
    applicationText: 'Apply Now',
    url:
    'https://scholarshiphiveedutancy.com/scholarships-in-italy/url',
    fee: '€ 50',
    cgpa:
    'MINIMUM CGPA 3.3 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'University of Padua (First Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unipd.it/',
    fee: '€ 30 (3 Programs)',
    cgpa:
    'MINIMUM CGPA 3.1 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'University of Macerata',
    applicationText: 'Apply Now',
    url:
    'https://apply.unimc.it/',
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Milano-Bicocca',
    applicationText: 'Apply Now',
    url:
    'https://apply.unimib.it/',
    fee: '€ 30',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Bergamo (First Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unibg.it/',
    fee: '€ 30',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Camerino',
    applicationText: 'Apply Now',
    url:
    'https://international.unicam.it/admissions/pre-admissions-2025-2026',
    fee: '€ 20',
    cgpa:
    'MINIMUM CGPA 3 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'University of Turin',
    applicationText: 'Apply Now',
    url:
    'https://apply.unito.it/',
    fee: '€ 60',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Bologna',
    applicationText: 'Apply Now',
    url:
    'https://scholarshiphiveedutancy.com/scholarships-in-italy/https',
    fee: 'No Fee / 20 / 50',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Florence',
    applicationText: 'Apply Now',
    url:
    'https://apply.unifi.it/',
    fee: '€ 20',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Politecnico di Milano 2nd Call (Architecture and Design)',
    applicationText: 'Apply Now',
    url:
    'https://aunicalogin.polimi.it/aunicalogin/aunicalogin.jsp?id_servizio=376&profile=0&__pj0=0&__pj1=a09e6bf1c059204105f6039e5361fe06',
    fee: '€ 150',
    cgpa:
    'MINIMUM CGPA 3.3 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'Sapienza University of Rome',
    applicationText: 'Apply Now',
    url:
    'https://www.uniroma1.it/en/admissions',
    fee: '€ 30',
    cgpa:
    'DIFFERENT CGPA REQUIREMENTS',
  ),
  _AdmissionData(
    university:
    'University of L’Aquila',
    applicationText: 'Apply Now',
    url:
    'https://hussainsilat.com/italian-public-universities/',
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Pisa',
    applicationText: 'Apply Now',
    url:
    'https://applymscenglish.unipi.it/en/studenti',
    fee: '€ 10',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Marche Polytechnic University',
    applicationText: 'Apply Now',
    url:
    'https://www.international.univpm.it/international-admissions-ay-2025-26-final/',
    fee: '€ 10',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Trento',
    applicationText: 'Apply Now',
    url:
    'https://hussainsilat.com/italian-public-universities/',
    fee: '€ 30',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Ca’ Foscari University of Venice',
    applicationText: 'Apply Now',
    url:
    'https://apply.unive.it/',
    fee: '€ 30',
    cgpa:
    'MINIMUM 2.8 CGPA REQUIRED',
  ),
  _AdmissionData(
    university:
    'Polytechnic University of Turin',
    applicationText: 'Apply Now',
    url:
    'https://www.polito.it/en/education/applying-studying-graduating/admissions-and-enrolment/master-s-degree-programmes/applicants-with-a-non-italian-qualification',
    fee: '€ 50',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Bergamo (Second Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unibg.it/',
    fee: '€ 30',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Siena',
    applicationText: 'Apply Now',
    url:
    'http://apply.unisi.it/',
    fee: '€ 49',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Tuscia',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Parma',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Padua (Limited Programs)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unipd.it/',
    fee: '€ 30',
    cgpa:
    'MINIMUM CGPA 3.1 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'University of Pavia (2nd Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unipv.eu/',
    fee: '€ 35',
    cgpa:
    'MINIMUM 2.65 CGPA REQUIRED',
  ),
  _AdmissionData(
    university:
    'University of Trieste',
    applicationText: 'Apply Now',
    url:
    'https://apply.units.it/',
    fee: '€ 10',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Milano-Bicocca (Limited)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unimib.it/',
    fee: '€ 30',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Politecnico di Milano (Engineering)',
    applicationText: 'Apply Now',
    url:
    'https://aunicalogin.polimi.it/aunicalogin/aunicalogin.jsp?id_servizio=376&profile=0&__pj0=0&__pj1=a09e6bf1c059204105f6039e5361fe06',
    fee: '€ 150',
    cgpa:
    'MINIMUM CGPA 3.3 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'University of Insubria',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa: '—',
  ),
  _AdmissionData(
    university:
    'University of Tor Vergata',
    applicationText: 'Apply Now',
    url:
    'https://delphi.uniroma2.it/totem/jsp/homeStudenti.jsp?language=EN',
    fee: '€ 30',
    cgpa:
    'DIFFERENT CGPA REQUIREMENTS',
  ),
  _AdmissionData(
    university:
    'University of Milan',
    applicationText: 'Apply Now',
    url:
    'https://cas.unimi.it/login?service=https%3A%2F%2Fstudente.unimi.it%2Fammissioni%2Fa%2FmagistraliLibero%2FcheckLogin.asp',
    fee: '€ 30',
    cgpa:
    'DIFFERENT CGPA REQUIREMENTS',
  ),
  _AdmissionData(
    university:
    'University of Parma',
    applicationText: 'Apply Now',
    url:
    'https://www.idem.unipr.it/',
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Messina',
    applicationText: 'Apply Now',
    url:
    'https://international.unime.it/study-us/application-and-admission',
    fee: '€ 150',
    cgpa:
    '70% for bachelor and 3 CGPA for master',
  ),
  _AdmissionData(
    university:
    'University of Catania',
    applicationText: 'Apply Now',
    url:
    'https://www.unict.it/en/news-events/university-catania-scholarships-202526',
    fee: '€ 10',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Brescia',
    applicationText: 'Apply Now',
    url:
    'https://hussainsilat.com/italian-public-universities/',
    fee: '€ 20',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Sassari',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Modena',
    applicationText: 'Apply Now',
    url:
    'https://www.esse3.unimore.it/AddressBook/IndirizziSubmit.do',
    fee: 'No Fee',
    cgpa:
    'DIFFERENT CGPA REQUIREMENTS',
  ),
  _AdmissionData(
    university:
    'University of Cassino',
    applicationText: 'Apply Now',
    url:
    'https://gomp.unicas.it/Home',
    fee: '€ 10',
    cgpa:
    'DIFFERENT CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Messina (Second Call)',
    applicationText: 'Apply Now',
    url:
    'https://international.unime.it/study-us/application-and-admission',
    fee: '€ 15',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Milano-Bicocca (Second)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unimib.it/',
    fee: '€ 30',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Turin (Bachelor)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unito.it/',
    fee: '€ 60',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Polytechnic University of Turin (2nd)',
    applicationText: 'Apply Now',
    url:
    'https://www.polito.it/en/education/applying-studying-graduating/admissions-and-enrolment/master-s-degree-programmes/applicants-with-a-non-italian-qualification',
    fee: '€ 50',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Bozen-Bolzano',
    applicationText: 'Apply Now',
    url:
    'https://hussainsilat.com/italian-public-universities/',
    fee: '€ 50',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Verona',
    applicationText: 'Apply Now',
    url:
    'https://www.univr.it/en/our-services/international-degree-seeking-students',
    fee: 'No Fee',
    cgpa:
    'MINIMUM 3 CGPA REQUIRED',
  ),
  _AdmissionData(
    university:
    'University of Trieste',
    applicationText: 'Apply Now',
    url:
    'https://apply.units.it/',
    fee: '€ 10',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Padua (Second Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unipd.it/',
    fee: '€ 30',
    cgpa:
    'MINIMUM CGPA 3.1 FOR PAKISTAN',
  ),
  _AdmissionData(
    university:
    'University of Calabria',
    applicationText: 'Apply Now',
    url:
    'https://hussainsilat.com/italian-public-universities/',
    fee: '€ 10',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Pavia (3rd Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unipv.eu/',
    fee: '€ 35',
    cgpa:
    'MINIMUM 2.65 CGPA REQUIRED',
  ),
  _AdmissionData(
    university:
    'University of Florence (Second Call)',
    applicationText: 'Apply Now',
    url:
    'https://apply.unifi.it/',
    fee: '€ 20',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Polytechnic University of Bari',
    applicationText:
    'Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'Roma Tre University',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Bari Aldo Moro',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Basilicata',
    applicationText:
    'University of Basilicata',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Campania Luigi Vanvitelli',
    applicationText:
    'Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Eastern Piedmont',
    applicationText:
    'Send email to program coordinator',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Ferrara',
    applicationText: 'Apply Now',
    url:
    'https://apply.unife.it/',
    fee: '€ 20',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Foggia',
    applicationText:
    'Send email to program coordinator',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Naples Federico II',
    applicationText:
    'Send email to program coordinator / Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Naples Parthenope',
    applicationText:
    'Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Palermo',
    applicationText: 'Apply Now',
    url:
    'https://immaweb.unipa.it/immareg/facelets/anag/ins_anag_generale.seam?partnerId=IMMAWEB',
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Perugia',
    applicationText:
    'Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Salento',
    applicationText:
    'Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Salerno',
    applicationText:
    'Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Teramo',
    applicationText:
    'Send email to program coordinator / Direct Pre Enrollment on Universitaly',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Cagliari',
    applicationText: '—',
    url: null,
    fee: 'No Fee',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
  _AdmissionData(
    university:
    'University of Udine',
    applicationText: 'Apply Now',
    url:
    'https://www.uniud.it/en/uniud-international/International_Students/enrolment-recognition-of-foreign-titles-and-diplomas',
    fee: '€ 20',
    cgpa:
    'NO CGPA REQUIREMENT',
  ),
];

class _NeonBackground
    extends StatefulWidget {
  const _NeonBackground();

  @override
  State<_NeonBackground> createState() =>
      _NeonBackgroundState();
}

class _NeonBackgroundState
    extends State<_NeonBackground>
    with SingleTickerProviderStateMixin {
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _NeonPainter(
            progress:
            _controller.value,
          ),
        );
      },
    );
  }
}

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
    final bool isDark =
        ThemeController.themeMode.value ==
            ThemeMode.dark;

    final Paint gridPaint = Paint()
      ..color = (isDark
          ? _neonBlue
          : const Color(0xFF77B8E6))
          .withOpacity(
        isDark ? 0.045 : 0.025,
      )
      ..strokeWidth = 1;

    const double spacing = 46;

    for (
    double x = 0;
    x <= size.width;
    x += spacing
    ) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(
          x +
              math.sin(
                progress *
                    math.pi *
                    2,
              ) *
                  8,
          size.height,
        ),
        gridPaint,
      );
    }

    for (
    double y = 0;
    y <= size.height;
    y += spacing
    ) {
      canvas.drawLine(
        Offset(0, y),
        Offset(
          size.width,
          y +
              math.cos(
                progress *
                    math.pi *
                    2,
              ) *
                  8,
        ),
        gridPaint,
      );
    }

    final Offset firstCenter =
    Offset(
      size.width * 0.18 +
          math.sin(
            progress *
                math.pi *
                2,
          ) *
              30,
      size.height * 0.12,
    );

    final Paint glow1 = Paint()
      ..shader = RadialGradient(
        colors: [
          _neonBlue.withOpacity(
            isDark ? 0.09 : 0.035,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: firstCenter,
          radius: 230,
        ),
      );

    canvas.drawCircle(
      firstCenter,
      230,
      glow1,
    );

    final Offset secondCenter =
    Offset(
      size.width * 0.84,
      size.height * 0.82 +
          math.cos(
            progress *
                math.pi *
                2,
          ) *
              25,
    );

    final Paint glow2 = Paint()
      ..shader = RadialGradient(
        colors: [
          _neonPurple.withOpacity(
            isDark ? 0.075 : 0.028,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: secondCenter,
          radius: 260,
        ),
      );

    canvas.drawCircle(
      secondCenter,
      260,
      glow2,
    );
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress;
  }
}