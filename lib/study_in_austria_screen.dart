import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInAustriaScreen extends StatefulWidget {
  const StudyInAustriaScreen({super.key});

  @override
  State<StudyInAustriaScreen> createState() => _StudyInAustriaScreenState();
}

class _StudyInAustriaScreenState extends State<StudyInAustriaScreen> {
  static const darkBackground = Color(0xFF050816);
  static const cardBackground = Color(0xFF0D1326);
  static const neonBlue = Color(0xFF00E5FF);
  static const neonPurple = Color(0xFF8B5CF6);
  static const textWhite = Color(0xFFF7FBFF);
  static const mutedText = Color(0xFFB9C7DE);
  static const austriaRed = Color(0xFFED2024);
  static const navy = Color(0xFF073B85);

  bool get _isDark => ThemeController.isDark;

  Color get _cardColor => _isDark ? cardBackground : Colors.white;

  Color get _primaryText =>
      _isDark ? textWhite : const Color(0xFF12335A);

  Color get _secondaryText =>
      _isDark ? mutedText : const Color(0xFF4F6480);

  Color get _softSurface =>
      _isDark ? Colors.white.withOpacity(.025) : const Color(0xFFF5F9FD);

  Color get _borderColor =>
      _isDark ? Colors.white.withOpacity(.08) : const Color(0xFFD7E5F0);

  final ScrollController _universityController = ScrollController();
  Timer? _universityTimer;

  final List<_AustriaStat> _stats = const [
    _AustriaStat(
      value: '39',
      label: 'UNIVERSITIES',
      icon: Icons.account_balance_rounded,
    ),
    _AustriaStat(
      value: '217+',
      label: "MASTER'S PROGRAMS",
      icon: Icons.school_rounded,
    ),
    _AustriaStat(
      value: '32+',
      label: "BACHELOR'S PROGRAMS",
      icon: Icons.menu_book_rounded,
    ),
    _AustriaStat(
      value: '20 hrs',
      label: 'WORK / WEEK',
      icon: Icons.work_history_rounded,
    ),
  ];

  final List<_AdvantageItem> _advantages = const [
    _AdvantageItem(
      icon: Icons.euro_rounded,
      title: 'Low Tuition Fees',
      description:
      'Public Austrian universities are around €726 per semester for many international students.',
    ),
    _AdvantageItem(
      icon: Icons.engineering_rounded,
      title: 'Applied Sciences (FH)',
      description:
      'Universities of Applied Sciences offer practical and career-focused study pathways.',
    ),
    _AdvantageItem(
      icon: Icons.work_rounded,
      title: 'Work While You Study',
      description:
      'Students can work part-time, subject to the applicable Austrian work and residence rules.',
    ),
    _AdvantageItem(
      icon: Icons.verified_user_rounded,
      title: 'Structured Visa Route',
      description:
      'A clear pathway covers admission, financial proof, accommodation and residence steps.',
    ),
  ];

  final List<_ProcessSection> _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow: 'CHOOSE YOUR STUDY LEVEL',
      title: 'Bachelor’s & Master’s Eligibility',
      description:
      'Austria offers both undergraduate and postgraduate pathways for international students. Requirements vary by university and programme.',
      items: [
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Bachelor’s Eligibility',
          description:
          '12 years of education\n'
              'Minimum 60% mentioned on the source page\n'
              '75–80%+ can be competitive for some options\n'
              'IELTS 6.0 may be required for English-taught programmes\n'
              'German-taught programmes may require A2–B2 German',
        ),
        _ProcessItem(
          icon: Icons.workspace_premium_rounded,
          title: 'Master’s Eligibility',
          description:
          '16 years of education\n'
              'Minimum CGPA 2.5 mentioned on the source page\n'
              '3.0–3.5 may be competitive for some programmes\n'
              'Many programmes are available in English\n'
              'IELTS 6.5 is a common benchmark; some programmes may ask for 7.0',
        ),
        _ProcessItem(
          icon: Icons.language_rounded,
          title: 'Language Notes',
          description:
          'English-taught programmes normally have English-language requirements. German-taught programmes may require German language proficiency.',
        ),
      ],
    ),
    _ProcessSection(
      number: '2',
      eyebrow: 'APPLICATION PROCESS TO STUDY IN AUSTRIA',
      title: 'Application Process to Study in Austria',
      description:
      'Follow the main stages from checking eligibility to arriving in Austria.',
      items: [
        _ProcessItem(
          icon: Icons.fact_check_rounded,
          title: '1. Check Academic Eligibility',
          description:
          'Select a suitable Bachelor’s or Master’s programme and check its exact admission requirements.',
        ),
        _ProcessItem(
          icon: Icons.verified_rounded,
          title: '2. Prepare & Attest Documents',
          description:
          'Prepare academic documents and complete the required attestation / verification steps.',
        ),
        _ProcessItem(
          icon: Icons.app_registration_rounded,
          title: '3. Apply to the University',
          description:
          'Submit the application, supporting documents and any programme-specific requirements.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: '4. Prepare Financial Proof',
          description:
          'Arrange the required proof of funds for living expenses and any sponsor income documentation that applies.',
        ),
        _ProcessItem(
          icon: Icons.home_work_rounded,
          title: '5. Accommodation & Visa',
          description:
          'Arrange suitable accommodation and prepare the relevant residence / student visa documentation.',
        ),
        _ProcessItem(
          icon: Icons.flight_takeoff_rounded,
          title: '6. Arrive in Austria',
          description:
          'After arrival, complete the required local registration and residence-card formalities.',
        ),
      ],
    ),
    _ProcessSection(
      number: '3',
      eyebrow: 'TUITION & COST BREAKDOWN',
      title: 'Tuition Fees & Other Costs',
      description:
      'The source page lists different ranges depending on the type of institution.',
      items: [
        _ProcessItem(
          icon: Icons.account_balance_rounded,
          title: 'Public Universities',
          description:
          'Approx. €726 per semester for many international students.',
        ),
        _ProcessItem(
          icon: Icons.engineering_rounded,
          title: 'Universities of Applied Sciences (FH)',
          description:
          'Approx. €1,500–€3,000 per semester. The source also mentions registration fees around €50–€387.',
        ),
        _ProcessItem(
          icon: Icons.business_rounded,
          title: 'Private Universities',
          description:
          'Approx. €6,000–€10,500 per semester. Application fees can be around €100–€300.',
        ),
      ],
    ),
    _ProcessSection(
      number: '4',
      eyebrow: 'FINANCIAL REQUIREMENT',
      title: 'Proof of Funds for Your Stay',
      description:
      'The source page gives age-based monthly living-expense figures and notes that sponsor income proof may also be required.',
      items: [
        _ProcessItem(
          icon: Icons.savings_rounded,
          title: 'Under 24',
          description:
          'Approx. €725 per month for living-expense proof.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: 'Age 24+',
          description:
          'Approx. €1,275 per month for living-expense proof.',
        ),
        _ProcessItem(
          icon: Icons.receipt_long_rounded,
          title: 'Annual Proof Range',
          description:
          'The page gives an approximate annual financial-proof range of €8,700–€15,700 depending on age and circumstances.',
        ),
      ],
    ),
  ];

  final List<_UniversityLogo> _universities = const [
    _UniversityLogo(
      name: 'TU Wien',
      detail:
      "16 Master's programs, from Data Science to Visual Computing.",
      icon: Icons.biotech_rounded,
    ),
    _UniversityLogo(
      name: 'WU Vienna',
      detail:
      "8 Master's programs; some options may require IELTS 7.0 or GMAT/GRE.",
      icon: Icons.business_center_rounded,
    ),
    _UniversityLogo(
      name: 'FH Joanneum',
      detail:
      "18 Master's programs, mostly practical and career-focused.",
      icon: Icons.precision_manufacturing_rounded,
    ),
    _UniversityLogo(
      name: 'MODUL University Vienna',
      detail:
      "5 Bachelor's and 5 Master's programs; private university.",
      icon: Icons.hotel_rounded,
    ),
    _UniversityLogo(
      name: 'University of Vienna',
      detail:
      "23 Master's programs across sciences, economics and humanities.",
      icon: Icons.account_balance_rounded,
    ),
    _UniversityLogo(
      name: 'BOKU',
      detail:
      "6 Master's programs in sustainability and life sciences.",
      icon: Icons.eco_rounded,
    ),
    _UniversityLogo(
      name: 'FH Technikum Wien',
      detail:
      "Joint-degree Master's options in engineering and health technology.",
      icon: Icons.memory_rounded,
    ),
  ];

  final List<_FaqItem> _faqs = const [
    _FaqItem(
      question: 'Do I need German to study in Austria?',
      answer:
      'Not always. Many Master’s programmes are available in English. German-taught programmes may require German proficiency, and the source page mentions A2–B2 for German-taught options.',
    ),
    _FaqItem(
      question: 'How much money is needed for the visa?',
      answer:
      'The source page gives age-based living-expense figures: around €725/month for students under 24 and around €1,275/month for students aged 24+, with sponsor income proof potentially required.',
    ),
    _FaqItem(
      question: 'Can I work part-time in Austria?',
      answer:
      'The source page states that students may work up to 20 hours per week, subject to the applicable conditions and permissions.',
    ),
    _FaqItem(
      question: 'When should I start my application?',
      answer:
      'Start early enough to handle university deadlines, document attestation, financial proof, accommodation and visa processing without rushing.',
    ),
  ];

  final GlobalKey _universitiesKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startUniversityAutoScroll();
    });
  }

  void _startUniversityAutoScroll() {
    _universityTimer?.cancel();

    _universityTimer = Timer.periodic(
      const Duration(milliseconds: 45),
          (_) {
        if (!_universityController.hasClients) return;

        final max = _universityController.position.maxScrollExtent;

        if (max <= 0) return;

        final next = _universityController.offset + 0.65;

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

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  Future<void> _callNumber() async {
    await _openUrl('tel:+923111101421');
  }

  Future<void> _openWhatsApp() async {
    await _openUrl(
      'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
    );
  }

  Future<void> _openMaps(String query) async {
    final encoded = Uri.encodeComponent(query);

    await _openUrl(
      'https://www.google.com/maps/search/?api=1&query=$encoded',
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    final isWide = width >= 900;

    final horizontal = width >= 1200
        ? 72.0
        : width >= 700
        ? 32.0
        : 18.0;

    return Scaffold(
      backgroundColor:
      _isDark ? darkBackground : const Color(0xFFF7FBFF),

      drawer: const AppDrawer(
        currentPage: 'Study in Austria',
      ),

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
        _isDark ? darkBackground : Colors.white,
        foregroundColor: _primaryText,

        title: Text(
          'Study in Austria',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: _primaryText,
          ),
        ),

        actions: [
          IconButton(
            tooltip: _isDark ? 'Light mode' : 'Dark mode',

            onPressed: () {
              setState(() {
                ThemeController.toggleTheme();
              });
            },

            icon: Icon(
              _isDark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: _isDark ? neonBlue : navy,
            ),
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: Stack(
        children: [
          const Positioned.fill(
            child: IgnorePointer(
              child: _NeonBackground(),
            ),
          ),

          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontal,
              ),

              child: Column(
                children: [
                  const SizedBox(height: 20),

                  _buildHero(isWide),

                  const SizedBox(height: 28),

                  _buildStats(isWide),

                  const SizedBox(height: 80),

                  _buildSectionHeading(
                    eyebrow: 'WHY AUSTRIA',
                    title: 'Why Choose ',
                    accent: 'Austria?',
                    description:
                    'A European study destination with public universities, applied sciences institutions and a range of Bachelor’s and Master’s options.',
                  ),

                  const SizedBox(height: 28),

                  _buildAdvantages(isWide),

                  const SizedBox(height: 80),

                  ..._processSections.expand(
                        (section) => [
                      _buildProcessSection(
                        section,
                        isWide,
                      ),
                      const SizedBox(height: 72),
                    ],
                  ),

                  _buildUniversitiesSection(isWide),

                  const SizedBox(height: 80),

                  _buildFaqSection(isWide),

                  const SizedBox(height: 80),

                  _buildContactSection(isWide),

                  const SizedBox(height: 70),

                  _buildFooter(),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(bool isWide) {
    return Container(
      padding: EdgeInsets.all(
        isWide ? 34 : 20,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),

        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: _isDark
              ? [
            const Color(0xFF0A1228),
            const Color(0xFF10162D),
            const Color(0xFF180E2E),
          ]
              : [
            Colors.white,
            const Color(0xFFF4FAFF),
            const Color(0xFFFFF5F5),
          ],
        ),

        border: Border.all(
          color: _borderColor,
        ),

        boxShadow: [
          BoxShadow(
            color: neonBlue.withOpacity(
              _isDark ? .08 : .04,
            ),
            blurRadius: 35,
            spreadRadius: 2,
          ),
        ],
      ),

      child: isWide
          ? Row(
        children: [
          Expanded(
            flex: 6,
            child: _buildHeroText(),
          ),

          const SizedBox(width: 28),

          Expanded(
            flex: 5,
            child: _buildHeroVisual(),
          ),
        ],
      )
          : Column(
        children: [
          _buildHeroText(),

          const SizedBox(height: 22),

          _buildHeroVisual(),
        ],
      ),
    );
  }

  Widget _buildHeroText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _pill('STUDY ABROAD • AUSTRIA'),

        const SizedBox(height: 18),

        Text(
          'Study in Austria',

          style: TextStyle(
            fontSize:
            MediaQuery.sizeOf(context).width >= 700
                ? 52
                : 39,

            height: 1.05,
            fontWeight: FontWeight.w900,
            color: _primaryText,
          ),
        ),

        const SizedBox(height: 10),

        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize:
              MediaQuery.sizeOf(context).width >= 700
                  ? 28
                  : 23,

              fontWeight: FontWeight.w800,
              color: _primaryText,
            ),

            children: const [
              TextSpan(
                text: 'Your pathway to ',
              ),

              TextSpan(
                text: 'Austria',
                style: TextStyle(
                  color: austriaRed,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        Text(
          'Study in Austria with complete admission guidance for Pakistani students pursuing Bachelor’s and Master’s degrees — from eligibility and document attestation to residence permits and student visas.',

          style: TextStyle(
            color: _secondaryText,
            height: 1.65,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 26),

        Wrap(
          spacing: 12,
          runSpacing: 12,

          children: [
            ElevatedButton.icon(
              onPressed: _openWhatsApp,

              icon: const Icon(
                Icons.rocket_launch_rounded,
              ),

              label: const Text(
                'Start Your Application',
              ),

              style: _primaryButtonStyle(),
            ),

            OutlinedButton.icon(
              onPressed: () {
                if (_universitiesKey.currentContext == null) {
                  return;
                }

                Scrollable.ensureVisible(
                  _universitiesKey.currentContext!,
                  duration: const Duration(
                    milliseconds: 550,
                  ),
                  curve: Curves.easeOut,
                );
              },

              icon: const Icon(
                Icons.account_balance_rounded,
              ),

              label: const Text(
                'View Universities',
              ),

              style: OutlinedButton.styleFrom(
                foregroundColor: _primaryText,

                side: BorderSide(
                  color: _isDark ? neonBlue : navy,
                ),

                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroVisual() {
    return AspectRatio(
      aspectRatio: 1.22,

      child: Container(
        clipBehavior: Clip.antiAlias,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),

          border: Border.all(
            color: _borderColor,
          ),

          color: _softSurface,

          boxShadow: [
            BoxShadow(
              color: austriaRed.withOpacity(.08),
              blurRadius: 30,
              spreadRadius: 2,
            ),
          ],
        ),

        child: Stack(
          fit: StackFit.expand,

          children: [
            Image.network(
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/austria-1-scaled.jpg',

              fit: BoxFit.cover,

              errorBuilder: (_, __, ___) =>
                  _fallbackAustriaVisual(),

              loadingBuilder: (
                  context,
                  child,
                  progress,
                  ) {
                if (progress == null) {
                  return child;
                }

                return _fallbackAustriaVisual(
                  loading: true,
                  progress: progress,
                );
              },
            ),

            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,

                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(.50),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(
              left: 18,
              bottom: 18,

              child: Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(.46),

                  borderRadius:
                  BorderRadius.circular(14),

                  border: Border.all(
                    color: Colors.white.withOpacity(.12),
                  ),
                ),

                child: const Row(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      color: Colors.white,
                    ),

                    SizedBox(width: 7),

                    Text(
                      'Vienna • Austria',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fallbackAustriaVisual({
    bool loading = false,
    ImageChunkEvent? progress,
  }) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF073B85),
            Color(0xFF2A5CA8),
            Color(0xFFED2024),
          ],

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),

      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            const Icon(
              Icons.flag_rounded,
              size: 78,
              color: Colors.white,
            ),

            const SizedBox(height: 12),

            const Text(
              'AUSTRIA',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 28,
                letterSpacing: 3,
              ),
            ),

            if (loading) ...[
              const SizedBox(height: 16),

              const SizedBox(
                width: 120,

                child: LinearProgressIndicator(
                  minHeight: 4,
                  backgroundColor: Colors.white24,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // FIXED:
  // GridView + fixed childAspectRatio removed.
  // Cards now grow according to their content.

  Widget _buildStats(bool isWide) {
    if (!isWide) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _statCard(_stats[0]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(_stats[1]),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _statCard(_stats[2]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _statCard(_stats[3]),
              ),
            ],
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,

      children: List.generate(
        _stats.length,
            (index) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: index == _stats.length - 1
                  ? 0
                  : 12,
            ),

            child: _statCard(
              _stats[index],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statCard(_AustriaStat stat) {
    return _glassCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            width: 45,
            height: 45,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: _isDark
                  ? neonBlue.withOpacity(.10)
                  : const Color(0xFFEAF7FF),

              border: Border.all(
                color: neonBlue.withOpacity(.30),
              ),
            ),

            child: Icon(
              stat.icon,
              color: neonBlue,
            ),
          ),

          const SizedBox(height: 9),

          Text(
            stat.value,

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: _primaryText,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            stat.label,
            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 10.5,
              letterSpacing: .7,
              fontWeight: FontWeight.w800,
              color: _secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading({
    required String eyebrow,
    required String title,
    required String accent,
    required String description,
  }) {
    return Column(
      children: [
        _pill(eyebrow),

        const SizedBox(height: 12),

        RichText(
          textAlign: TextAlign.center,

          text: TextSpan(
            style: TextStyle(
              fontSize:
              MediaQuery.sizeOf(context).width >= 700
                  ? 40
                  : 30,

              fontWeight: FontWeight.w900,
              color: _primaryText,
            ),

            children: [
              TextSpan(text: title),

              TextSpan(
                text: accent,
                style: const TextStyle(
                  color: austriaRed,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 760,
          ),

          child: Text(
            description,
            textAlign: TextAlign.center,

            style: TextStyle(
              color: _secondaryText,
              height: 1.65,
              fontSize: 15.5,
            ),
          ),
        ),
      ],
    );
  }

  // FIXED:
  // No fixed childAspectRatio.
  // This prevents text from overflowing vertically.

  Widget _buildAdvantages(bool isWide) {
    if (!isWide) {
      return Column(
        children: _advantages.map(
              (item) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: 14,
              ),
              child: _advantageCard(item),
            );
          },
        ).toList(),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth =
            (constraints.maxWidth - 42) / 4;

        return Wrap(
          spacing: 14,
          runSpacing: 14,

          children: _advantages.map(
                (item) {
              return SizedBox(
                width: cardWidth,
                child: _advantageCard(item),
              );
            },
          ).toList(),
        );
      },
    );
  }

  Widget _advantageCard(_AdvantageItem item) {
    return _glassCard(
      topBorderColor: austriaRed,

      child: Column(
        mainAxisSize: MainAxisSize.min,

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Container(
            width: 50,
            height: 50,

            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(15),

              color: austriaRed.withOpacity(
                _isDark ? .10 : .08,
              ),

              border: Border.all(
                color: austriaRed.withOpacity(.28),
              ),
            ),

            child: Icon(
              item.icon,
              color: austriaRed,
            ),
          ),

          const SizedBox(height: 17),

          Text(
            item.title,

            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: _primaryText,
            ),
          ),

          const SizedBox(height: 9),

          Text(
            item.description,

            style: TextStyle(
              color: _secondaryText,
              height: 1.6,
              fontSize: 14.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcessSection(
      _ProcessSection section,
      bool isWide,
      ) {
    if (!isWide) {
      return Column(
        children: [
          _sectionIntroCard(section),

          const SizedBox(height: 18),

          _processGrid(
            section.items,
            false,
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        Expanded(
          flex: 4,
          child: _sectionIntroCard(section),
        ),

        const SizedBox(width: 18),

        Expanded(
          flex: 7,
          child: _processGrid(
            section.items,
            true,
          ),
        ),
      ],
    );
  }

  Widget _sectionIntroCard(
      _ProcessSection section,
      ) {
    return _glassCard(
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
                width: 50,
                height: 50,

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(15),

                  gradient: const LinearGradient(
                    colors: [
                      neonBlue,
                      neonPurple,
                    ],
                  ),
                ),

                child: Center(
                  child: Text(
                    section.number,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: _pill(
                  section.eyebrow,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            section.title,

            style: TextStyle(
              fontSize: 26,
              height: 1.15,
              fontWeight: FontWeight.w900,
              color: _primaryText,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            section.description,

            style: TextStyle(
              color: _secondaryText,
              height: 1.65,
              fontSize: 14.5,
            ),
          ),
        ],
      ),
    );
  }

  // FIXED:
  // Removed GridView with fixed childAspectRatio.
  // Wrap calculates the card height naturally.

  Widget _processGrid(
      List<_ProcessItem> items,
      bool isWide,
      ) {
    if (!isWide) {
      return Column(
        children: items.map(
              (item) {
            return Padding(
              padding: const EdgeInsets.only(
                bottom: 14,
              ),

              child: _processCard(item),
            );
          },
        ).toList(),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth =
            (constraints.maxWidth - 14) / 2;

        return Wrap(
          spacing: 14,
          runSpacing: 14,

          children: items.map(
                (item) {
              return SizedBox(
                width: itemWidth,
                child: _processCard(item),
              );
            },
          ).toList(),
        );
      },
    );
  }

  Widget _processCard(_ProcessItem item) {
    return _glassCard(
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Container(
            width: 48,
            height: 48,

            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(14),

              color: neonBlue.withOpacity(
                _isDark ? .09 : .07,
              ),

              border: Border.all(
                color: neonBlue.withOpacity(.25),
              ),
            ),

            child: Icon(
              item.icon,
              color: neonBlue,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                Text(
                  item.title,

                  style: TextStyle(
                    color: _primaryText,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  item.description,

                  style: TextStyle(
                    color: _secondaryText,
                    height: 1.58,
                    fontSize: 13.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUniversitiesSection(
      bool isWide,
      ) {
    return Container(
      key: _universitiesKey,

      child: Column(
        children: [
          _buildSectionHeading(
            eyebrow: '39 UNIVERSITIES',
            title: 'A Wide Directory ',
            accent: 'to Choose From',
            description:
            "From technical universities to applied sciences institutes, Austria offers 217 Master's and 32 Bachelor's programmes to match a range of profiles.",
          ),

          const SizedBox(height: 28),

          SizedBox(
            height: isWide ? 260 : 300,

            child: ListView.separated(
              controller:
              _universityController,

              scrollDirection:
              Axis.horizontal,

              physics:
              const BouncingScrollPhysics(),

              padding:
              const EdgeInsets.symmetric(
                vertical: 5,
              ),

              itemCount:
              _universities.length,

              separatorBuilder: (_, __) =>
              const SizedBox(width: 14),

              itemBuilder: (_, i) {
                return SizedBox(
                  width: isWide ? 280 : 275,

                  child: _universityCard(
                    _universities[i],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _universityCard(
      _UniversityLogo item,
      ) {
    return _glassCard(
      child: Column(
        mainAxisSize: MainAxisSize.max,

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(15),

                  gradient: const LinearGradient(
                    colors: [
                      navy,
                      austriaRed,
                    ],
                  ),
                ),

                child: Icon(
                  item.icon,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  item.name,

                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 16.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 17),

          Text(
            item.detail,

            style: TextStyle(
              color: _secondaryText,
              height: 1.58,
              fontSize: 13.5,
            ),
          ),

          const Spacer(),

          Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 18,
                color: neonBlue,
              ),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  'Explore programme options',

                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFaqSection(bool isWide) {
    if (isWide) {
      return Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          Expanded(
            flex: 4,

            child: _glassCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [
                  _pill(
                    'QUESTIONS, ANSWERED',
                  ),

                  const SizedBox(height: 15),

                  Text(
                    'Less Guesswork,',

                    style: TextStyle(
                      color: _primaryText,
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const Text(
                    'Better Decisions',

                    style: TextStyle(
                      color: austriaRed,
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    'Get the main study and application points in one place before starting your Austria application.',

                    style: TextStyle(
                      color: _secondaryText,
                      height: 1.65,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            flex: 7,
            child: _faqList(),
          ),
        ],
      );
    }

    return Column(
      children: [
        _buildSectionHeading(
          eyebrow: 'QUESTIONS, ANSWERED',
          title: 'Less Guesswork, ',
          accent: 'Better Decisions',
          description:
          'Get the main study and application points in one place before starting your Austria application.',
        ),

        const SizedBox(height: 22),

        _faqList(),
      ],
    );
  }

  Widget _faqList() {
    return Column(
      children: List.generate(
        _faqs.length,

            (i) => Padding(
          padding: EdgeInsets.only(
            bottom: i == _faqs.length - 1
                ? 0
                : 12,
          ),

          child: _buildFaqTile(
            _faqs[i],
          ),
        ),
      ),
    );
  }

  Widget _buildFaqTile(
      _FaqItem item,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? .92 : 1,
        ),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: _borderColor,
        ),
      ),

      child: ExpansionTile(
        tilePadding:
        const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 3,
        ),

        childrenPadding:
        const EdgeInsets.fromLTRB(
          17,
          0,
          17,
          18,
        ),

        iconColor:
        _isDark ? neonBlue : navy,

        collapsedIconColor:
        _secondaryText,

        title: Text(
          item.question,

          style: TextStyle(
            color: _primaryText,
            fontWeight: FontWeight.w900,
            fontSize: 15,
          ),
        ),

        children: [
          Align(
            alignment: Alignment.centerLeft,

            child: Text(
              item.answer,

              style: TextStyle(
                color: _secondaryText,
                height: 1.6,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection(
      bool isWide,
      ) {
    return Container(
      padding: EdgeInsets.all(
        isWide ? 32 : 22,
      ),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(28),

        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: [
            Color(0xFF073B85),
            Color(0xFF371A70),
            Color(0xFF8B1630),
          ],
        ),

        boxShadow: [
          BoxShadow(
            color: neonPurple.withOpacity(.16),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),

      child: isWide
          ? Row(
        children: [
          Expanded(
            child: _contactText(),
          ),

          const SizedBox(width: 22),

          Expanded(
            child: _contactActions(),
          ),
        ],
      )
          : Column(
        children: [
          _contactText(),

          const SizedBox(height: 22),

          _contactActions(),
        ],
      ),
    );
  }

  Widget _contactText() {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const Text(
          'Ready to Start Your Austria Journey?',

          style: TextStyle(
            color: Colors.white,
            fontSize: 31,
            height: 1.15,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          'Get admission guidance, document support and visa-file assistance for your study plan.',

          style: TextStyle(
            color: Colors.white.withOpacity(.82),
            height: 1.65,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Widget _contactActions() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,

      children: [
        FilledButton.icon(
          onPressed: _openWhatsApp,

          icon: const Icon(
            Icons.chat_rounded,
          ),

          label: const Text(
            'WhatsApp',
          ),

          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor:
            const Color(0xFF073B85),

            padding:
            const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 14,
            ),

            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(14),
            ),
          ),
        ),

        OutlinedButton.icon(
          onPressed: _callNumber,

          icon: const Icon(
            Icons.phone_rounded,
          ),

          label: const Text(
            '+92 3111101421',
          ),

          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,

            side: BorderSide(
              color: Colors.white.withOpacity(.5),
            ),

            padding:
            const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 14,
            ),

            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Text(
          'SCHOLARSHIPHIVE EDUTANCY',

          style: TextStyle(
            color: _primaryText,
            fontSize: 15,
            letterSpacing: 1.7,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          'Lahore • Islamabad • Minchinabad',

          textAlign: TextAlign.center,

          style: TextStyle(
            color: _secondaryText,
            fontSize: 13.5,
          ),
        ),

        const SizedBox(height: 6),

        InkWell(
          onTap: _callNumber,

          borderRadius:
          BorderRadius.circular(12),

          child: Padding(
            padding: const EdgeInsets.all(8),

            child: Text(
              '+92 3111101421',

              style: TextStyle(
                color:
                _isDark ? neonBlue : navy,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        Wrap(
          spacing: 10,

          children: [
            IconButton(
              tooltip: 'Instagram',

              onPressed: () => _openUrl(
                'https://www.instagram.com/scholarshiphiveedutancy/',
              ),

              icon: Icon(
                Icons.camera_alt_rounded,
                color: _secondaryText,
              ),
            ),

            IconButton(
              tooltip: 'WhatsApp',

              onPressed: _openWhatsApp,

              icon: Icon(
                Icons.chat_rounded,
                color: _secondaryText,
              ),
            ),

            IconButton(
              tooltip: 'Facebook',

              onPressed: () => _openUrl(
                'https://www.facebook.com/AbdulWahabTBO/',
              ),

              icon: Icon(
                Icons.facebook_rounded,
                color: _secondaryText,
              ),
            ),

            IconButton(
              tooltip: 'Lahore Office',

              onPressed: () => _openMaps(
                'ScholarshipHive Edutancy Lahore',
              ),

              icon: Icon(
                Icons.location_on_rounded,
                color: _secondaryText,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        Text(
          '© ${DateTime.now().year} ScholarshipHive Edutancy. All rights reserved.',

          textAlign: TextAlign.center,

          style: TextStyle(
            color: _secondaryText,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _pill(String text) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),

      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(999),

        color: _isDark
            ? neonBlue.withOpacity(.08)
            : const Color(0xFFEAF7FF),

        border: Border.all(
          color: neonBlue.withOpacity(.25),
        ),
      ),

      child: Text(
        text,

        maxLines: 2,
        overflow: TextOverflow.ellipsis,

        style: TextStyle(
          color: _isDark ? neonBlue : navy,
          fontSize: 10.5,
          letterSpacing: .8,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  ButtonStyle _primaryButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor:
      _isDark ? neonBlue : navy,

      foregroundColor:
      _isDark ? Colors.black : Colors.white,

      elevation: 0,

      padding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 15,
      ),

      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(14),
      ),
    );
  }

  Widget _glassCard({
    required Widget child,
    Color? topBorderColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(19),

      decoration: BoxDecoration(
        color: _cardColor.withOpacity(
          _isDark ? .88 : 1,
        ),

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(
          color: _borderColor,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              _isDark ? .16 : .05,
            ),

            blurRadius: 24,

            offset: const Offset(0, 10),
          ),
        ],
      ),

      foregroundDecoration:
      topBorderColor == null
          ? null
          : BoxDecoration(
        borderRadius:
        BorderRadius.circular(20),

        border: Border(
          top: BorderSide(
            color: topBorderColor,
            width: 4,
          ),
        ),
      ),

      child: child,
    );
  }
}

class _AustriaStat {
  final String value;
  final String label;
  final IconData icon;

  const _AustriaStat({
    required this.value,
    required this.label,
    required this.icon,
  });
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
  final String title;
  final String description;

  const _ProcessItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _UniversityLogo {
  final String name;
  final String detail;
  final IconData icon;

  const _UniversityLogo({
    required this.name,
    required this.detail,
    required this.icon,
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
    final isDark = ThemeController.isDark;

    return AnimatedBuilder(
      animation: _controller,

      builder: (_, __) {
        return CustomPaint(
          painter: _NeonPainter(
            progress: _controller.value,
            isDark: isDark,
          ),
        );
      },
    );
  }
}

class _NeonPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  const _NeonPainter({
    required this.progress,
    required this.isDark,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    if (!isDark) {
      final p = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: [
            Color(0xFFF8FCFF),
            Color(0xFFF7FAFF),
            Color(0xFFFFF8F8),
          ],
        ).createShader(
          Offset.zero & size,
        );

      canvas.drawRect(
        Offset.zero & size,
        p,
      );

      return;
    }

    final base = Paint()
      ..color = const Color(
        0xFF050816,
      );

    canvas.drawRect(
      Offset.zero & size,
      base,
    );

    final t = progress * math.pi * 2;

    final blueGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF00E5FF)
              .withOpacity(.10),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width *
                (.15 + .05 * math.sin(t)),

            size.height * .18,
          ),

          radius: size.width * .45,
        ),
      );

    canvas.drawRect(
      Offset.zero & size,
      blueGlow,
    );

    final purpleGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF8B5CF6)
              .withOpacity(.09),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width *
                (.86 + .04 * math.cos(t)),

            size.height * .42,
          ),

          radius: size.width * .40,
        ),
      );

    canvas.drawRect(
      Offset.zero & size,
      purpleGlow,
    );

    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0xFF00E5FF)
          .withOpacity(.035);

    const gap = 44.0;

    for (
    double x = -size.height;
    x < size.width + size.height;
    x += gap
    ) {
      final shift =
          (progress * 70) % gap;

      final path = Path()
        ..moveTo(
          x + shift,
          0,
        )
        ..lineTo(
          x + size.height + shift,
          size.height,
        );

      canvas.drawPath(
        path,
        line,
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