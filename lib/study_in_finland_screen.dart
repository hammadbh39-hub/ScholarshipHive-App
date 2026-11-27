import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

// ============================================================
// GLOBAL COLORS
// ============================================================

const Color kDarkBackground = Color(0xFF050816);
const Color kDarkCard = Color(0xFF0D1326);
const Color kNeonBlue = Color(0xFF00E5FF);
const Color kNeonPurple = Color(0xFF8B5CF6);
const Color kTextWhite = Color(0xFFF7FBFF);
const Color kSecondaryText = Color(0xFFB9C7DE);

// ============================================================
// STUDY IN FINLAND SCREEN
// ============================================================

class StudyInFinlandScreen extends StatefulWidget {
  const StudyInFinlandScreen({super.key});

  @override
  State<StudyInFinlandScreen> createState() =>
      _StudyInFinlandScreenState();
}

class _StudyInFinlandScreenState
    extends State<StudyInFinlandScreen> {
  final ScrollController _scrollController =
  ScrollController();

  Future<void> _callAgent() async {
    final Uri phoneUri =
    Uri.parse('tel:+923111101421');

    try {
      await launchUrl(phoneUri);
    } catch (_) {}
  }

  Future<void> _openWhatsApp() async {
    final Uri uri = Uri.parse(
      'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
    );

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  Future<void> _openInstagram() async {
    final Uri uri = Uri.parse(
      'https://www.instagram.com/scholarshiphiveedutancy/',
    );

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  Future<void> _openFacebook() async {
    final Uri uri = Uri.parse(
      'https://www.facebook.com/AbdulWahabTBO/',
    );

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  Future<void> _openWebsite() async {
    final Uri uri = Uri.parse(
      'https://scholarshiphiveedutancy.com/',
    );

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, mode, _) {
        final bool isDark =
            mode == ThemeMode.dark;

        return Scaffold(
          backgroundColor: isDark
              ? kDarkBackground
              : const Color(0xFFF5F8FF),

          drawer: const AppDrawer(
            currentPage: 'Study in Finland',
          ),

          appBar: AppBar(
            elevation: 0,
            backgroundColor: isDark
                ? kDarkBackground
                : const Color(0xFFF5F8FF),
            surfaceTintColor: Colors.transparent,

            iconTheme: IconThemeData(
              color: isDark
                  ? kTextWhite
                  : const Color(0xFF101827),
            ),

            titleSpacing: 0,

            title: Text(
              'Study in Finland',
              style: TextStyle(
                color: isDark
                    ? kTextWhite
                    : const Color(0xFF101827),
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),

            actions: [
              IconButton(
                tooltip: 'Toggle Theme',
                onPressed: () {
                  ThemeController.toggleTheme();
                },
                icon: Icon(
                  isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: isDark
                      ? kNeonBlue
                      : kNeonPurple,
                ),
              ),

              IconButton(
                tooltip: 'Call Agent',
                onPressed: _callAgent,
                icon: Icon(
                  Icons.call_rounded,
                  color: isDark
                      ? kNeonBlue
                      : kNeonPurple,
                ),
              ),

              IconButton(
                tooltip: 'WhatsApp',
                onPressed: _openWhatsApp,
                icon: Icon(
                  Icons.chat_rounded,
                  color: isDark
                      ? kNeonBlue
                      : kNeonPurple,
                ),
              ),

              const SizedBox(width: 6),
            ],
          ),

          floatingActionButton:
          FloatingActionButton.extended(
            onPressed: _callAgent,
            backgroundColor: kNeonBlue,
            foregroundColor: kDarkBackground,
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
              Positioned.fill(
                child: _NeonBackground(
                  isDark: isDark,
                ),
              ),

              SafeArea(
                top: false,
                child: Scrollbar(
                  controller: _scrollController,
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics:
                    const BouncingScrollPhysics(),
                    padding:
                    const EdgeInsets.only(
                      bottom: 110,
                    ),
                    child: Column(
                      children: [
                        _buildHero(
                          context,
                          isDark,
                        ),

                        _buildWhyFinland(
                          context,
                          isDark,
                        ),

                        _buildCostOverview(
                          context,
                          isDark,
                        ),

                        _buildTuition(
                          context,
                          isDark,
                        ),

                        _buildLivingExpenses(
                          context,
                          isDark,
                        ),

                        _buildProofOfFunds(
                          context,
                          isDark,
                        ),

                        _buildFirstYearBudget(
                          context,
                          isDark,
                        ),

                        _buildTotalBudget(
                          context,
                          isDark,
                        ),

                        _buildFaq(
                          context,
                          isDark,
                        ),

                        _buildContact(
                          context,
                          isDark,
                        ),

                        _buildOffices(
                          context,
                          isDark,
                        ),

                        _buildFooter(
                          context,
                          isDark,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // HERO
  // ============================================================

  Widget _buildHero(
      BuildContext context,
      bool isDark,
      ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        36,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 850;

          final Widget content = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _sectionLabel(
                isDark: isDark,
                text:
                "BACHELOR'S & MASTER'S PROGRAMS",
              ),

              const SizedBox(height: 18),

              ShaderMask(
                shaderCallback: (bounds) {
                  return const LinearGradient(
                    colors: [
                      kNeonBlue,
                      kNeonPurple,
                    ],
                  ).createShader(bounds);
                },
                child: Text(
                  'Study in\nFinland',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: wide ? 62 : 48,
                    height: .98,
                    letterSpacing: -2,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Study in Finland with access to '
                    'high-quality education, modern '
                    'teaching methods, excellent career '
                    'opportunities and globally recognized '
                    'universities.',
                style: TextStyle(
                  color: isDark
                      ? kSecondaryText
                      : const Color(0xFF52617A),
                  fontSize: 15,
                  height: 1.75,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                'Finland is known for safety, '
                    'innovation and a strong '
                    'student-focused education environment.',
                style: TextStyle(
                  color: isDark
                      ? kSecondaryText
                      : const Color(0xFF52617A),
                  fontSize: 15,
                  height: 1.75,
                ),
              ),

              const SizedBox(height: 22),

              _responsiveButtons(
                isDark: isDark,
              ),

              const SizedBox(height: 24),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _miniInfo(
                    isDark: isDark,
                    title: 'Globally Recognized',
                    subtitle:
                    'Quality education & modern methods',
                  ),
                  _miniInfo(
                    isDark: isDark,
                    title: 'Safe Environment',
                    subtitle:
                    'Comfortable student life',
                  ),
                  _miniInfo(
                    isDark: isDark,
                    title: 'Career Opportunities',
                    subtitle:
                    'Strong international exposure',
                  ),
                ],
              ),
            ],
          );

          if (!wide) {
            return content;
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: content,
              ),

              const SizedBox(width: 34),

              Expanded(
                flex: 4,
                child: _heroImage(
                  isDark: isDark,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _heroImage({
    required bool isDark,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(28),
        border: Border.all(
          color: kNeonBlue.withOpacity(.25),
        ),
        boxShadow: [
          BoxShadow(
            color:
            kNeonBlue.withOpacity(.08),
            blurRadius: 35,
            spreadRadius: 4,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(28),
        child: AspectRatio(
          aspectRatio: 1.05,
          child: Image.network(
            'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/finland-scaled.jpg',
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
                color: isDark
                    ? kDarkCard
                    : Colors.white,
                alignment: Alignment.center,
                child:
                const CircularProgressIndicator(
                  color: kNeonBlue,
                ),
              );
            },
            errorBuilder: (
                context,
                error,
                stackTrace,
                ) {
              return Container(
                color: isDark
                    ? kDarkCard
                    : Colors.white,
                alignment: Alignment.center,
                child: const Icon(
                  Icons
                      .image_not_supported_rounded,
                  color: kNeonBlue,
                  size: 50,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ============================================================
  // RESPONSIVE BUTTONS
  // ============================================================

  Widget _responsiveButtons({
    required bool isDark,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool small =
            constraints.maxWidth < 390;

        if (small) {
          return Column(
            crossAxisAlignment:
            CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                onPressed: _openWhatsApp,
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  kNeonBlue,
                  foregroundColor:
                  kDarkBackground,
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
                  size: 19,
                ),
                label: const Text(
                  'Contact Us ↗',
                  style: TextStyle(
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              OutlinedButton.icon(
                onPressed: _callAgent,
                style:
                OutlinedButton.styleFrom(
                  foregroundColor: isDark
                      ? kTextWhite
                      : const Color(
                    0xFF111827,
                  ),
                  side: BorderSide(
                    color:
                    kNeonPurple
                        .withOpacity(.55),
                  ),
                  padding:
                  const EdgeInsets.symmetric(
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
                  Icons.call_rounded,
                  color: kNeonPurple,
                ),
                label: const Text(
                  'Call Agent',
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
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: _openWhatsApp,
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                kNeonBlue,
                foregroundColor:
                kDarkBackground,
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(30),
                ),
              ),
              icon: const Icon(
                Icons.chat_rounded,
                size: 19,
              ),
              label: const Text(
                'Contact Us ↗',
                style: TextStyle(
                  fontWeight:
                  FontWeight.w800,
                ),
              ),
            ),

            OutlinedButton.icon(
              onPressed: _callAgent,
              style:
              OutlinedButton.styleFrom(
                foregroundColor: isDark
                    ? kTextWhite
                    : const Color(
                  0xFF111827,
                ),
                side: BorderSide(
                  color:
                  kNeonPurple
                      .withOpacity(.55),
                ),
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
                Icons.call_rounded,
                color: kNeonPurple,
              ),
              label: const Text(
                'Call Agent',
                style: TextStyle(
                  fontWeight:
                  FontWeight.w800,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // WHY FINLAND
  // ============================================================

  Widget _buildWhyFinland(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'WHY FINLAND',
      title: 'Why study in Finland?',
      description:
      'Finland combines modern education, safety, innovation and international career opportunities.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final int columns =
          constraints.maxWidth >= 1000
              ? 4
              : constraints.maxWidth >= 650
              ? 2
              : 1;

          final items = [
            (
            Icons.school_rounded,
            'Globally Recognized Universities',
            'Finnish universities offer internationally recognized programs with modern learning methods.',
            ),
            (
            Icons.shield_rounded,
            'Safe Cities',
            'Finland provides a secure and comfortable environment for international students.',
            ),
            (
            Icons.lightbulb_rounded,
            'Innovation-Focused',
            'Students learn in an education system that strongly values research, innovation and practical skills.',
            ),
            (
            Icons.workspace_premium_rounded,
            'Scholarships Available',
            'Eligible international students may find scholarship opportunities depending on the university and program.',
            ),
          ];

          return GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 190,
            ),
            itemBuilder:
                (context, index) {
              final item = items[index];

              return _featureCard(
                isDark: isDark,
                icon: item.$1,
                title: item.$2,
                description: item.$3,
              );
            },
          );
        },
      ),
    );
  }

  // ============================================================
  // COST OVERVIEW
  // ============================================================

  Widget _buildCostOverview(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'COST STRUCTURE',
      title: 'Four costs to plan for',
      description:
      'Understanding the main expenses helps you prepare a realistic Finland study budget.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 700;

          final items = [
            (
            Icons.school_rounded,
            'Tuition Fee',
            'Bachelor’s: €6,000–€10,000/year\nMaster’s: €8,000–€15,000/year',
            ),
            (
            Icons.home_rounded,
            'Living Expenses',
            'Around €700–€900 per month depending on lifestyle and city.',
            ),
            (
            Icons
                .account_balance_wallet_rounded,
            'Proof of Funds',
            'Around €8,000–€10,000 for financial proof.',
            ),
            (
            Icons.flight_takeoff_rounded,
            'Residence + Flight',
            'Residence permit plus approximately 2–3 lac PKR one-way flight after approval.',
            ),
          ];

          if (!wide) {
            return Column(
              children: [
                for (final item in items) ...[
                  _costCard(
                    isDark: isDark,
                    icon: item.$1,
                    title: item.$2,
                    description: item.$3,
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              for (int i = 0;
              i < items.length;
              i++) ...[
                Expanded(
                  child: _costCard(
                    isDark: isDark,
                    icon: items[i].$1,
                    title: items[i].$2,
                    description: items[i].$3,
                  ),
                ),
                if (i != items.length - 1)
                  const SizedBox(width: 12),
              ],
            ],
          );
        },
      ),
    );
  }

  // ============================================================
  // TUITION
  // ============================================================

  Widget _buildTuition(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'TUITION FEES',
      title: 'Tuition fees in Finland',
      description:
      'Tuition varies according to the university, program and degree level.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 700;

          final bachelor = _priceCard(
            isDark: isDark,
            icon: Icons.school_rounded,
            title: "Bachelor's Programs",
            amount: '€6,000–€10,000',
            period: 'per year',
            description:
            'Tuition depends on the university and selected Bachelor’s program.',
          );

          final master = _priceCard(
            isDark: isDark,
            icon:
            Icons.workspace_premium_rounded,
            title: "Master's Programs",
            amount: '€8,000–€15,000',
            period: 'per year',
            description:
            'Master’s tuition varies by institution, field and program.',
          );

          if (!wide) {
            return Column(
              children: [
                bachelor,
                const SizedBox(height: 14),
                master,
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Expanded(child: bachelor),
              const SizedBox(width: 14),
              Expanded(child: master),
            ],
          );
        },
      ),
    );
  }

  // ============================================================
  // LIVING EXPENSES
  // ============================================================

  Widget _buildLivingExpenses(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'LIVING EXPENSES',
      title: 'Plan your monthly living costs',
      description:
      'The source page estimates around €700–€900 per month for living expenses.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 750;

          final left = _infoCard(
            isDark: isDark,
            icon:
            Icons.calendar_month_rounded,
            title: 'Monthly Estimate',
            children: const [
              '€700–€900 per month',
              'Approximately 2–2.7 lac PKR',
            ],
          );

          final right = _infoCard(
            isDark: isDark,
            icon: Icons.date_range_rounded,
            title: 'Yearly Estimate',
            children: const [
              '€8,400–€10,800 per year',
              'Approximately 25–32 lac PKR',
            ],
          );

          if (!wide) {
            return Column(
              children: [
                left,
                const SizedBox(height: 14),
                right,
              ],
            );
          }

          return Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Expanded(child: left),
              const SizedBox(width: 14),
              Expanded(child: right),
            ],
          );
        },
      ),
    );
  }

  // ============================================================
  // PROOF OF FUNDS
  // ============================================================

  Widget _buildProofOfFunds(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'PROOF OF FUNDS',
      title: 'Financial proof to prepare',
      description:
      'The Finland cost guidance estimates €8,000–€10,000 for proof of funds.',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color:
          isDark ? kDarkCard : Colors.white,
          borderRadius:
          BorderRadius.circular(24),
          border: Border.all(
            color: kNeonBlue.withOpacity(.18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                isDark ? .16 : .05,
              ),
              blurRadius: 24,
              offset:
              const Offset(0, 10),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool wide =
                constraints.maxWidth >= 700;

            final left = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                _iconBox(
                  Icons.account_balance_rounded,
                  kNeonBlue,
                ),
                const SizedBox(height: 16),
                Text(
                  '€8,000–€10,000',
                  style: TextStyle(
                    color: isDark
                        ? kTextWhite
                        : const Color(
                      0xFF111827,
                    ),
                    fontSize: 30,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  '≈ 24–30 lac PKR',
                  style: TextStyle(
                    color: kNeonBlue,
                    fontSize: 15,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ],
            );

            final right = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                _bullet(
                  isDark: isDark,
                  text:
                  'Funds may be shown through a student account.',
                ),
                _bullet(
                  isDark: isDark,
                  text:
                  'A sponsor account may also be used according to the source guidance.',
                ),
                _bullet(
                  isDark: isDark,
                  text:
                  'Sponsor documentation can include affidavit and relationship proof.',
                ),
              ],
            );

            if (!wide) {
              return Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  left,
                  const SizedBox(height: 24),
                  right,
                ],
              );
            }

            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Expanded(child: left),
                const SizedBox(width: 40),
                Expanded(child: right),
              ],
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // FIRST YEAR BUDGET
  // ============================================================

  Widget _buildFirstYearBudget(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'REALISTIC FIRST YEAR BUDGET',
      title:
      'Prepare a realistic first-year plan',
      description:
      'The source page gives an estimated first-year range of €15,000–€22,000.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final int columns =
          constraints.maxWidth >= 950
              ? 4
              : constraints.maxWidth >= 600
              ? 2
              : 1;

          final items = [
            (
            '01',
            'Application Fee',
            '€100–€150\n≈ 30,000–45,000 PKR',
            Icons.assignment_rounded,
            ),
            (
            '02',
            'Tuition',
            'Bachelor’s €6k–€10k\nMaster’s €8k–€15k',
            Icons.school_rounded,
            ),
            (
            '03',
            'Residence Permit',
            '€350–€450\nPlus applicable biometrics',
            Icons.badge_rounded,
            ),
            (
            '04',
            'Flight',
            'Approx. 2–3 lac PKR\none-way after approval',
            Icons.flight_takeoff_rounded,
            ),
          ];

          return GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 220,
            ),
            itemBuilder:
                (context, index) {
              final item = items[index];

              return _budgetCard(
                isDark: isDark,
                number: item.$1,
                title: item.$2,
                description: item.$3,
                icon: item.$4,
              );
            },
          );
        },
      ),
    );
  }

  // ============================================================
  // TOTAL BUDGET
  // ============================================================

  Widget _buildTotalBudget(
      BuildContext context,
      bool isDark,
      ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        42,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius:
          BorderRadius.circular(28),
          gradient: LinearGradient(
            colors: [
              kNeonBlue.withOpacity(.12),
              kNeonPurple.withOpacity(.12),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: kNeonBlue.withOpacity(.25),
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool wide =
                constraints.maxWidth >= 760;

            final intro = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                _sectionLabel(
                  isDark: isDark,
                  text:
                  'TOTAL ESTIMATED BUDGET',
                ),
                const SizedBox(height: 16),
                Text(
                  '€15,000–€22,000',
                  style: TextStyle(
                    color: isDark
                        ? kTextWhite
                        : const Color(
                      0xFF111827,
                    ),
                    fontSize:
                    wide ? 42 : 34,
                    fontWeight:
                    FontWeight.w900,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  '≈ 45–68 lac PKR',
                  style: TextStyle(
                    color: kNeonBlue,
                    fontSize: 18,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'This includes tuition, living expenses, '
                      'residence permit fee and flight based '
                      'on the source page estimates.',
                  style: TextStyle(
                    color: isDark
                        ? kSecondaryText
                        : const Color(
                      0xFF52617A,
                    ),
                    fontSize: 14,
                    height: 1.65,
                  ),
                ),
              ],
            );

            final cases = Column(
              children: [
                _budgetCase(
                  isDark: isDark,
                  title: 'Budget Case',
                  description:
                  'Low tuition + shared living: 40–45 lac PKR.',
                ),
                const SizedBox(height: 10),
                _budgetCase(
                  isDark: isDark,
                  title: 'Medium Case',
                  description:
                  'Balanced tuition and living costs: 45–55 lac PKR.',
                ),
                const SizedBox(height: 10),
                _budgetCase(
                  isDark: isDark,
                  title: 'Higher Case',
                  description:
                  'Higher tuition + higher living: 55–68 lac PKR.',
                ),
                const SizedBox(height: 10),
                _budgetCase(
                  isDark: isDark,
                  title: 'Proof of Funds',
                  description:
                  '€8,000–€10,000 (24–30 lac PKR).',
                ),
              ],
            );

            if (!wide) {
              return Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  intro,
                  const SizedBox(height: 26),
                  cases,
                ],
              );
            }

            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: intro,
                ),
                const SizedBox(width: 35),
                Expanded(
                  flex: 5,
                  child: cases,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // FAQ
  // ============================================================

  Widget _buildFaq(
      BuildContext context,
      bool isDark,
      ) {
    final questions = [
      (
      'How much does tuition cost in Finland?',
      'Bachelor’s programs range from €6,000–€10,000 per year, and Master’s programs from €8,000–€15,000 per year, depending on the university and program.',
      ),
      (
      'What is the average monthly living cost?',
      'Around €700–€900 per month, covering accommodation, food, transport, utilities and personal expenses according to the source guidance.',
      ),
      (
      'How much do I need to show as proof of funds?',
      'The source page gives an estimate of €8,000–€10,000, approximately 24–30 lac PKR, with student or sponsor account documentation.',
      ),
      (
      'What is the total first-year budget?',
      'Approximately €15,000–€22,000, or around 45–68 lac PKR, including tuition, living expenses, residence permit fee and flight.',
      ),
    ];

    return _sectionWrapper(
      isDark: isDark,
      label: 'QUESTIONS, ANSWERED',
      title:
      'Less guesswork. Better planning.',
      description:
      'The main Finland cost questions gathered into one place.',
      child: Column(
        children: [
          for (int i = 0;
          i < questions.length;
          i++) ...[
            _faqTile(
              isDark: isDark,
              question: questions[i].$1,
              answer: questions[i].$2,
              initiallyExpanded: i == 0,
            ),
            if (i != questions.length - 1)
              const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // CONTACT
  // ============================================================

  Widget _buildContact(
      BuildContext context,
      bool isDark,
      ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        40,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color:
          isDark ? kDarkCard : Colors.white,
          borderRadius:
          BorderRadius.circular(28),
          border: Border.all(
            color:
            kNeonPurple.withOpacity(.25),
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool wide =
                constraints.maxWidth >= 700;

            final text = Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                _sectionLabel(
                  isDark: isDark,
                  text: 'NEED GUIDANCE?',
                ),
                const SizedBox(height: 14),
                Text(
                  'Plan your Finland study journey with guidance.',
                  style: TextStyle(
                    color: isDark
                        ? kTextWhite
                        : const Color(
                      0xFF111827,
                    ),
                    fontSize:
                    wide ? 30 : 25,
                    height: 1.15,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Get help with university selection, '
                      'admission planning and the next steps '
                      'for your application.',
                  style: TextStyle(
                    color: isDark
                        ? kSecondaryText
                        : const Color(
                      0xFF52617A,
                    ),
                    fontSize: 14,
                    height: 1.7,
                  ),
                ),
              ],
            );

            final buttons = Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _socialButton(
                  isDark: isDark,
                  icon: Icons.chat_rounded,
                  label: 'WhatsApp',
                  onPressed: _openWhatsApp,
                ),
                _socialButton(
                  isDark: isDark,
                  icon:
                  Icons.camera_alt_rounded,
                  label: 'Instagram',
                  onPressed: _openInstagram,
                ),
                _socialButton(
                  isDark: isDark,
                  icon: Icons.facebook,
                  label: 'Facebook',
                  onPressed: _openFacebook,
                ),
              ],
            );

            if (!wide) {
              return Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  text,
                  const SizedBox(height: 22),
                  buttons,
                ],
              );
            }

            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(child: text),
                const SizedBox(width: 25),
                Flexible(child: buttons),
              ],
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // OFFICES
  // ============================================================

  Widget _buildOffices(
      BuildContext context,
      bool isDark,
      ) {
    return _sectionWrapper(
      isDark: isDark,
      label: 'OUR OFFICES',
      title: 'Visit us',
      description:
      'ScholarshipHive Edutancy offices in Pakistan.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final int columns =
          constraints.maxWidth >= 900
              ? 3
              : constraints.maxWidth >= 600
              ? 2
              : 1;

          final offices = [
            (
            'Lahore',
            '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan',
            Icons.location_city_rounded,
            ),
            (
            'Islamabad',
            '2- P3CF+4CM Islamabad, Pakistan',
            Icons.apartment_rounded,
            ),
            (
            'Minchinabad',
            '5H68+WMC Minchinabad, Pakistan',
            Icons.location_on_rounded,
            ),
          ];

          return GridView.builder(
            itemCount: offices.length,
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 205,
            ),
            itemBuilder:
                (context, index) {
              final office =
              offices[index];

              return Container(
                padding:
                const EdgeInsets.all(
                  20,
                ),
                decoration:
                BoxDecoration(
                  color: isDark
                      ? kDarkCard
                      : Colors.white,
                  borderRadius:
                  BorderRadius.circular(
                    22,
                  ),
                  border: Border.all(
                    color: kNeonBlue
                        .withOpacity(.16),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [
                    _iconBox(
                      office.$3,
                      kNeonPurple,
                    ),
                    const SizedBox(
                        height: 15),
                    Text(
                      office.$1,
                      style: TextStyle(
                        color: isDark
                            ? kTextWhite
                            : const Color(
                          0xFF111827,
                        ),
                        fontSize: 20,
                        fontWeight:
                        FontWeight.w900,
                      ),
                    ),
                    const SizedBox(
                        height: 8),
                    Expanded(
                      child: Text(
                        office.$2,
                        style: TextStyle(
                          color: isDark
                              ? kSecondaryText
                              : const Color(
                            0xFF52617A,
                          ),
                          fontSize: 13,
                          height: 1.55,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ============================================================
  // FOOTER
  // ============================================================

  Widget _buildFooter(
      BuildContext context,
      bool isDark,
      ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        10,
        18,
        25,
      ),
      child: Column(
        children: [
          Divider(
            color: isDark
                ? Colors.white.withOpacity(.08)
                : Colors.black.withOpacity(.08),
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: _openWebsite,
            child: Text(
              'ScholarshipHive Edutancy',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDark
                    ? kTextWhite
                    : const Color(
                  0xFF111827,
                ),
                fontSize: 16,
                fontWeight:
                FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Study in Finland • Admission • Guidance • Support',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  : const Color(
                0xFF68758A,
              ),
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '© ${DateTime.now().year} ScholarshipHive Edutancy',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  .withOpacity(.7)
                  : const Color(
                0xFF8994A5,
              ),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION WRAPPER
  // ============================================================

  Widget _sectionWrapper({
    required bool isDark,
    required String label,
    required String title,
    required String description,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        28,
        18,
        20,
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _sectionLabel(
            isDark: isDark,
            text: label,
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(0xFF111827),
              fontSize: 31,
              height: 1.1,
              fontWeight: FontWeight.w900,
              letterSpacing: -.8,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  : const Color(0xFF52617A),
              fontSize: 14,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 22),
          child,
        ],
      ),
    );
  }

  // ============================================================
  // SECTION LABEL
  // ============================================================

  Widget _sectionLabel({
    required bool isDark,
    required String text,
  }) {
    return Row(
      children: [
        Container(
          width: 25,
          height: 2,
          decoration: BoxDecoration(
            color: kNeonBlue,
            borderRadius:
            BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
            overflow:
            TextOverflow.ellipsis,
            style: const TextStyle(
              color: kNeonBlue,
              fontSize: 10,
              fontWeight:
              FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // MINI INFO
  // ============================================================

  Widget _miniInfo({
    required bool isDark,
    required String title,
    required String subtitle,
  }) {
    return Container(
      constraints:
      const BoxConstraints(
        minWidth: 170,
        maxWidth: 280,
      ),
      padding:
      const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(.035)
            : Colors.white.withOpacity(.8),
        borderRadius:
        BorderRadius.circular(17),
        border: Border.all(
          color:
          kNeonBlue.withOpacity(.14),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 12,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  : const Color(
                0xFF68758A,
              ),
              fontSize: 10,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // FEATURE CARD
  // ============================================================

  Widget _featureCard({
    required bool isDark,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? kDarkCard
            : Colors.white,
        borderRadius:
        BorderRadius.circular(22),
        border: Border.all(
          color:
          kNeonBlue.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _iconBox(
            icon,
            kNeonBlue,
          ),
          const SizedBox(height: 14),
          Text(
            title,
            maxLines: 2,
            overflow:
            TextOverflow.ellipsis,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 16,
              height: 1.2,
              fontWeight:
              FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              description,
              style: TextStyle(
                color: isDark
                    ? kSecondaryText
                    : const Color(
                  0xFF52617A,
                ),
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // COST CARD
  // ============================================================

  Widget _costCard({
    required bool isDark,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? kDarkCard
            : Colors.white,
        borderRadius:
        BorderRadius.circular(21),
        border: Border.all(
          color:
          kNeonPurple.withOpacity(.16),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _iconBox(
            icon,
            kNeonPurple,
          ),
          const SizedBox(height: 13),
          Text(
            title,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 15,
              fontWeight:
              FontWeight.w900,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            description,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  : const Color(
                0xFF52617A,
              ),
              fontSize: 12,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PRICE CARD
  // ============================================================

  Widget _priceCard({
    required bool isDark,
    required IconData icon,
    required String title,
    required String amount,
    required String period,
    required String description,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark
            ? kDarkCard
            : Colors.white,
        borderRadius:
        BorderRadius.circular(24),
        border: Border.all(
          color:
          kNeonBlue.withOpacity(.18),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _iconBox(
            icon,
            kNeonBlue,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 18,
              fontWeight:
              FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            amount,
            style: const TextStyle(
              color: kNeonBlue,
              fontSize: 27,
              fontWeight:
              FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            period,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  : const Color(
                0xFF68758A,
              ),
              fontSize: 12,
              fontWeight:
              FontWeight.w700,
            ),
          ),
          const SizedBox(height: 13),
          Text(
            description,
            style: TextStyle(
              color: isDark
                  ? kSecondaryText
                  : const Color(
                0xFF52617A,
              ),
              fontSize: 13,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO CARD
  // ============================================================

  Widget _infoCard({
    required bool isDark,
    required IconData icon,
    required String title,
    required List<String> children,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(21),
      decoration: BoxDecoration(
        color: isDark
            ? kDarkCard
            : Colors.white,
        borderRadius:
        BorderRadius.circular(23),
        border: Border.all(
          color:
          kNeonPurple.withOpacity(.16),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          _iconBox(
            icon,
            kNeonPurple,
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 18,
              fontWeight:
              FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          for (final item in children) ...[
            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding:
                  EdgeInsets.only(
                    top: 6,
                  ),
                  child: Icon(
                    Icons.circle,
                    size: 6,
                    color: kNeonBlue,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      color: isDark
                          ? kSecondaryText
                          : const Color(
                        0xFF52617A,
                      ),
                      fontSize: 14,
                      height: 1.55,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // BUDGET CARD
  // ============================================================

  Widget _budgetCard({
    required bool isDark,
    required String number,
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? kDarkCard
            : Colors.white,
        borderRadius:
        BorderRadius.circular(22),
        border: Border.all(
          color:
          kNeonBlue.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,
            children: [
              Container(
                width: 38,
                height: 38,
                alignment:
                Alignment.center,
                decoration:
                BoxDecoration(
                  color: kNeonBlue
                      .withOpacity(.1),
                  shape:
                  BoxShape.circle,
                ),
                child: Text(
                  number,
                  style:
                  const TextStyle(
                    color: kNeonBlue,
                    fontSize: 11,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
              ),
              Icon(
                icon,
                color: kNeonPurple,
                size: 23,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            title,
            maxLines: 2,
            overflow:
            TextOverflow.ellipsis,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 16,
              fontWeight:
              FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Text(
              description,
              style: TextStyle(
                color: isDark
                    ? kSecondaryText
                    : const Color(
                  0xFF52617A,
                ),
                fontSize: 12,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BUDGET CASE
  // ============================================================

  Widget _budgetCase({
    required bool isDark,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black
            .withOpacity(.15)
            : Colors.white
            .withOpacity(.75),
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color:
          kNeonPurple.withOpacity(.15),
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: kNeonBlue,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isDark
                        ? kTextWhite
                        : const Color(
                      0xFF111827,
                    ),
                    fontSize: 13,
                    fontWeight:
                    FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: isDark
                        ? kSecondaryText
                        : const Color(
                      0xFF52617A,
                    ),
                    fontSize: 11,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // FAQ TILE
  // ============================================================

  Widget _faqTile({
    required bool isDark,
    required String question,
    required String answer,
    bool initiallyExpanded = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? kDarkCard
            : Colors.white,
        borderRadius:
        BorderRadius.circular(18),
        border: Border.all(
          color:
          kNeonBlue.withOpacity(.13),
        ),
      ),
      child: Theme(
        data: Theme.of(context)
            .copyWith(
          dividerColor:
          Colors.transparent,
        ),
        child: ExpansionTile(
          initiallyExpanded:
          initiallyExpanded,
          tilePadding:
          const EdgeInsets
              .symmetric(
            horizontal: 17,
            vertical: 2,
          ),
          childrenPadding:
          const EdgeInsets.fromLTRB(
            17,
            0,
            17,
            17,
          ),
          iconColor: kNeonBlue,
          collapsedIconColor:
          kNeonPurple,
          title: Text(
            question,
            style: TextStyle(
              color: isDark
                  ? kTextWhite
                  : const Color(
                0xFF111827,
              ),
              fontSize: 14,
              fontWeight:
              FontWeight.w800,
            ),
          ),
          children: [
            Align(
              alignment:
              Alignment.centerLeft,
              child: Text(
                answer,
                style: TextStyle(
                  color: isDark
                      ? kSecondaryText
                      : const Color(
                    0xFF52617A,
                  ),
                  fontSize: 13,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SOCIAL BUTTON
  // ============================================================

  Widget _socialButton({
    required bool isDark,
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style:
      OutlinedButton.styleFrom(
        foregroundColor: isDark
            ? kTextWhite
            : const Color(
          0xFF111827,
        ),
        side: BorderSide(
          color:
          kNeonBlue.withOpacity(.28),
        ),
        padding:
        const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(14),
        ),
      ),
      icon: Icon(
        icon,
        color: kNeonBlue,
        size: 18,
      ),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight:
          FontWeight.w800,
        ),
      ),
    );
  }

  // ============================================================
  // BULLET
  // ============================================================

  Widget _bullet({
    required bool isDark,
    required String text,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 12,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          const Padding(
            padding:
            EdgeInsets.only(top: 4),
            child: Icon(
              Icons.check_circle_rounded,
              color: kNeonBlue,
              size: 18,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: isDark
                    ? kSecondaryText
                    : const Color(
                  0xFF52617A,
                ),
                fontSize: 13,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ICON BOX
  // ============================================================

  Widget _iconBox(
      IconData icon,
      Color color,
      ) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withOpacity(.10),
        borderRadius:
        BorderRadius.circular(13),
        border: Border.all(
          color:
          color.withOpacity(.22),
        ),
      ),
      child: Icon(
        icon,
        color: color,
        size: 22,
      ),
    );
  }
}

// ============================================================
// ANIMATED NEON BACKGROUND
// ============================================================

class _NeonBackground
    extends StatefulWidget {
  final bool isDark;

  const _NeonBackground({
    required this.isDark,
  });

  @override
  State<_NeonBackground> createState() =>
      _NeonBackgroundState();
}

class _NeonBackgroundState
    extends State<_NeonBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController
  _controller;

  late final List<_NeonDot> _dots;

  @override
  void initState() {
    super.initState();

    final random = math.Random(17);

    _dots = List.generate(
      95,
          (_) {
        return _NeonDot(
          x: random.nextDouble(),
          y: random.nextDouble(),
          radius:
          0.7 +
              random.nextDouble() * 1.8,
          speed:
          0.05 +
              random.nextDouble() * .14,
          phase:
          random.nextDouble() *
              math.pi *
              2,
          purple: random.nextBool(),
        );
      },
    );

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
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _NeonPainter(
              progress:
              _controller.value,
              dots: _dots,
              isDark:
              widget.isDark,
            ),
          );
        },
      ),
    );
  }
}

// ============================================================
// NEON DOT
// ============================================================

class _NeonDot {
  final double x;
  final double y;
  final double radius;
  final double speed;
  final double phase;
  final bool purple;

  _NeonDot({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.phase,
    required this.purple,
  });
}

// ============================================================
// NEON PAINTER
// ============================================================

class _NeonPainter
    extends CustomPainter {
  final double progress;
  final List<_NeonDot> dots;
  final bool isDark;

  _NeonPainter({
    required this.progress,
    required this.dots,
    required this.isDark,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    if (isDark) {
      _paintDark(canvas, size);
    } else {
      _paintLight(canvas, size);
    }
  }

  // ==========================================================
  // DARK BACKGROUND
  // ==========================================================

  void _paintDark(
      Canvas canvas,
      Size size,
      ) {
    final Paint gridPaint =
    Paint()
      ..color =
      Colors.white.withOpacity(.025)
      ..strokeWidth = 1;

    const double gridSize = 55;

    for (
    double x = 0;
    x <= size.width;
    x += gridSize
    ) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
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
        gridPaint,
      );
    }

    // CYAN GLOW
    final Paint cyanGlow =
    Paint()
      ..shader = RadialGradient(
        colors: [
          kNeonBlue.withOpacity(.08),
          kNeonBlue.withOpacity(.02),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .12,
            size.height * .08,
          ),
          radius: 280,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .12,
        size.height * .08,
      ),
      280,
      cyanGlow,
    );

    // PURPLE GLOW
    final Paint purpleGlow =
    Paint()
      ..shader = RadialGradient(
        colors: [
          kNeonPurple.withOpacity(.07),
          kNeonPurple.withOpacity(.015),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .9,
            size.height * .25,
          ),
          radius: 320,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .9,
        size.height * .25,
      ),
      320,
      purpleGlow,
    );

    // MOVING DOTS
    for (final dot in dots) {
      final double wave =
          math.sin(
            progress *
                math.pi *
                2 *
                dot.speed *
                8 +
                dot.phase,
          ) *
              7;

      double dx =
          dot.x * size.width;

      double dy =
          dot.y * size.height +
              wave;

      if (dy < -10) {
        dy = size.height + 10;
      }

      if (dy > size.height + 10) {
        dy = -10;
      }

      final Paint dotPaint =
      Paint()
        ..color =
        (dot.purple
            ? kNeonPurple
            : kNeonBlue)
            .withOpacity(.18);

      canvas.drawCircle(
        Offset(dx, dy),
        dot.radius,
        dotPaint,
      );
    }
  }

  // ==========================================================
  // LIGHT BACKGROUND
  // ==========================================================

  void _paintLight(
      Canvas canvas,
      Size size,
      ) {
    final Paint gridPaint =
    Paint()
      ..color =
      Colors.black.withOpacity(.018)
      ..strokeWidth = 1;

    const double gridSize = 55;

    for (
    double x = 0;
    x <= size.width;
    x += gridSize
    ) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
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
        gridPaint,
      );
    }

    // CYAN LIGHT GLOW
    final Paint cyanGlow =
    Paint()
      ..shader = RadialGradient(
        colors: [
          kNeonBlue.withOpacity(.045),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .1,
            size.height * .1,
          ),
          radius: 250,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .1,
        size.height * .1,
      ),
      250,
      cyanGlow,
    );

    // PURPLE LIGHT GLOW
    final Paint purpleGlow =
    Paint()
      ..shader = RadialGradient(
        colors: [
          kNeonPurple.withOpacity(.035),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * .9,
            size.height * .2,
          ),
          radius: 280,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .9,
        size.height * .2,
      ),
      280,
      purpleGlow,
    );

    // MOVING DOTS
    for (final dot in dots) {
      final double wave =
          math.sin(
            progress *
                math.pi *
                2 *
                dot.speed *
                8 +
                dot.phase,
          ) *
              7;

      double dx =
          dot.x * size.width;

      double dy =
          dot.y * size.height +
              wave;

      if (dy < -10) {
        dy = size.height + 10;
      }

      if (dy > size.height + 10) {
        dy = -10;
      }

      final Paint dotPaint =
      Paint()
        ..color =
        (dot.purple
            ? kNeonPurple
            : kNeonBlue)
            .withOpacity(.07);

      canvas.drawCircle(
        Offset(dx, dy),
        dot.radius,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress ||
        oldDelegate.isDark != isDark;
  }
}