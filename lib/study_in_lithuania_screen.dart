import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInLithuaniaScreen extends StatefulWidget {
  const StudyInLithuaniaScreen({super.key});

  @override
  State<StudyInLithuaniaScreen> createState() =>
      _StudyInLithuaniaScreenState();
}

class _StudyInLithuaniaScreenState extends State<StudyInLithuaniaScreen>
    with SingleTickerProviderStateMixin {
  // =========================================================
  // COLORS — SAME THEME AS OTHER STUDY SCREENS
  // =========================================================

  static const Color darkBackground = Color(0xFF050816);
  static const Color darkCard = Color(0xFF0D1326);

  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonPurple = Color(0xFF8B5CF6);

  static const Color lightBackground = Color(0xFFF6F9FF);
  static const Color lightCard = Colors.white;

  static const Color whiteText = Color(0xFFF7FBFF);
  static const Color mutedText = Color(0xFFB9C7DE);
  static const Color darkText = Color(0xFF172033);

  // =========================================================
  // UNIVERSITY SCROLL
  // =========================================================

  final ScrollController _universityController = ScrollController();

  Timer? _universityTimer;

  // =========================================================
  // HERO IMAGE
  // Source page image:
  // Lithuania-scaled.jpg
  // =========================================================

  static const String lithuaniaHeroImage =
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/Lithuania-scaled.jpg';

  // =========================================================
  // SOCIAL / CONTACT LINKS
  // =========================================================

  static const String whatsappChannel =
      'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

  static const String instagram =
      'https://www.instagram.com/scholarshiphiveedutancy/';

  static const String facebook =
      'https://www.facebook.com/AbdulWahabTBO/';

  static const String phoneNumber = '+923111101421';

  // =========================================================
  // WHY LITHUANIA
  // =========================================================

  final List<_AdvantageItem> _advantages = const [
    _AdvantageItem(
      icon: Icons.check_circle_outline_rounded,
      title: 'Smooth Admission',
      description:
      'Apply with a straightforward document checklist and receive guidance through the admission process.',
    ),
    _AdvantageItem(
      icon: Icons.language_rounded,
      title: 'IELTS / MOI',
      description:
      'The Lithuania page highlights IELTS 5.5+ or Medium of Instruction as language options for the application pathway.',
    ),
    _AdvantageItem(
      icon: Icons.account_balance_rounded,
      title: 'European Education',
      description:
      'Bachelor’s and Master’s opportunities at recognized Lithuanian universities.',
    ),
    _AdvantageItem(
      icon: Icons.family_restroom_rounded,
      title: 'Family Support',
      description:
      'The source page highlights guidance related to spouse and children in the residence-permit pathway.',
    ),
  ];

  // =========================================================
  // LITHUANIA CONTENT
  // =========================================================

  final List<_ProcessSection> _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow: 'STUDY IN LITHUANIA',
      title: 'Bachelor’s & Master’s Programs',
      description:
      'A European education pathway for Pakistani students looking to study at recognized Lithuanian universities.',
      items: [
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Degree Levels',
          description:
          'Bachelor’s and Master’s programs are highlighted for international students.',
        ),
        _ProcessItem(
          icon: Icons.public_rounded,
          title: 'European Pathway',
          description:
          'Study in Lithuania as part of your European higher-education journey.',
        ),
        _ProcessItem(
          icon: Icons.menu_book_rounded,
          title: 'English-Taught Study',
          description:
          'The official Study in Lithuania portal states that its listed study programmes are taught in English.',
        ),
      ],
    ),
    _ProcessSection(
      number: '2',
      eyebrow: 'APPLICATION PROCESS',
      title: 'From Program Selection to Admission',
      description:
      'A clear route from choosing your programme to receiving admission confirmation.',
      items: [
        _ProcessItem(
          icon: Icons.search_rounded,
          step: 'STEP 01',
          title: 'Choose University & Program',
          description:
          'Find the university and study programme that matches your academic goals.',
        ),
        _ProcessItem(
          icon: Icons.upload_file_rounded,
          step: 'STEP 02',
          title: 'Prepare Documents',
          description:
          'Prepare your passport, academic certificates, transcripts and other required application documents.',
        ),
        _ProcessItem(
          icon: Icons.send_rounded,
          step: 'STEP 03',
          title: 'Apply Online',
          description:
          'Submit the application according to the requirements of your chosen Lithuanian university.',
        ),
        _ProcessItem(
          icon: Icons.mark_email_read_rounded,
          step: 'STEP 04',
          title: 'Admission Confirmation',
          description:
          'Accepted candidates receive confirmation and further instructions from the university.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          step: 'STEP 05',
          title: 'Prepare Financial Documents',
          description:
          'Organize the financial and supporting documents required for your next stage.',
        ),
        _ProcessItem(
          icon: Icons.flight_takeoff_rounded,
          step: 'STEP 06',
          title: 'Visa / Residence Process',
          description:
          'After admission, prepare the applicable immigration documents and follow the official process.',
        ),
      ],
    ),
    _ProcessSection(
      number: '3',
      eyebrow: 'QUICK REQUIREMENTS',
      title: 'Everything at a Glance',
      description:
      'The essentials highlighted by the Lithuania study page before you begin your application.',
      items: [
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Degree Levels',
          description:
          'Bachelor’s & Master’s programs at recognized Lithuanian universities.',
        ),
        _ProcessItem(
          icon: Icons.translate_rounded,
          title: 'Language',
          description:
          'IELTS 5.5+ or Medium of Instruction is highlighted on the supplied Lithuania page.',
        ),
        _ProcessItem(
          icon: Icons.badge_rounded,
          title: 'Visa / Residence',
          description:
          'The page highlights the D Visa and Temporary Residence Permit pathway for international students.',
        ),
        _ProcessItem(
          icon: Icons.euro_rounded,
          title: 'EU / Schengen',
          description:
          'Lithuania is presented as a European Union and Schengen study destination.',
        ),
      ],
    ),
    _ProcessSection(
      number: '4',
      eyebrow: 'APPLICATION REQUIREMENTS',
      title: 'What You Need to Apply',
      description:
      'Prepare your documents carefully before submitting your application.',
      items: [
        _ProcessItem(
          icon: Icons.badge_outlined,
          title: 'Identity',
          description:
          'Valid passport copy and identification documents.',
        ),
        _ProcessItem(
          icon: Icons.school_outlined,
          title: 'Academic Documents',
          description:
          'Educational certificates, degrees and academic transcripts.',
        ),
        _ProcessItem(
          icon: Icons.description_outlined,
          title: 'Application Documents',
          description:
          'CV, Motivation Letter and other programme-specific documents where required.',
        ),
        _ProcessItem(
          icon: Icons.translate_outlined,
          title: 'Language Proof',
          description:
          'Provide the required language evidence according to the selected university and programme.',
        ),
      ],
    ),
    _ProcessSection(
      number: '5',
      eyebrow: 'STUDENT LIFE',
      title: 'Your European Study Journey',
      description:
      'Plan your accommodation, documents, finances and arrival well before travelling.',
      items: [
        _ProcessItem(
          icon: Icons.home_work_rounded,
          title: 'Accommodation',
          description:
          'Plan university accommodation or private housing before your arrival.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: 'Budget Planning',
          description:
          'Review tuition, accommodation, living expenses and other costs for your selected programme.',
        ),
        _ProcessItem(
          icon: Icons.support_agent_rounded,
          title: 'Guidance & Support',
          description:
          'Get assistance with admission documents, application preparation and the visa/residence pathway.',
        ),
      ],
    ),
  ];

  // =========================================================
  // UNIVERSITIES
  // =========================================================

  final List<_UniversityItem> _universities = const [
    _UniversityItem(
      name: 'Vilnius University',
      city: 'Vilnius',
      programs: '90 listed programmes',
      icon: Icons.account_balance_rounded,
    ),
    _UniversityItem(
      name: 'Lithuanian University of Health Sciences',
      city: 'Kaunas',
      programs: '18 listed programmes',
      icon: Icons.local_hospital_rounded,
    ),
    _UniversityItem(
      name: 'VILNIUS TECH',
      city: 'Vilnius',
      programs: '65 listed programmes',
      icon: Icons.engineering_rounded,
    ),
    _UniversityItem(
      name: 'European Humanities University',
      city: 'Vilnius',
      programs: '22 listed programmes',
      icon: Icons.menu_book_rounded,
    ),
    _UniversityItem(
      name: 'Vytautas Magnus University',
      city: 'Kaunas',
      programs: '41 listed programmes',
      icon: Icons.school_rounded,
    ),
    _UniversityItem(
      name: 'Kaunas University of Technology',
      city: 'Kaunas',
      programs: '84 listed programmes',
      icon: Icons.memory_rounded,
    ),
    _UniversityItem(
      name: 'Mykolas Romeris University',
      city: 'Vilnius',
      programs: '31 listed programmes',
      icon: Icons.gavel_rounded,
    ),
    _UniversityItem(
      name: 'LCC International University',
      city: 'Klaipėda',
      programs: '8 listed programmes',
      icon: Icons.public_rounded,
    ),
    _UniversityItem(
      name: 'Klaipeda University',
      city: 'Klaipėda',
      programs: '26 listed programmes',
      icon: Icons.waves_rounded,
    ),
    _UniversityItem(
      name: 'ISM University of Management and Economics',
      city: 'Vilnius',
      programs: '10 listed programmes',
      icon: Icons.business_center_rounded,
    ),
  ];

  // =========================================================
  // LIFECYCLE
  // =========================================================

  @override
  void initState() {
    super.initState();

    _universityTimer = Timer.periodic(
      const Duration(milliseconds: 35),
          (_) {
        if (!_universityController.hasClients) return;

        final maxScroll = _universityController.position.maxScrollExtent;

        if (maxScroll <= 0) return;

        double nextOffset =
            _universityController.offset + 0.7;

        if (nextOffset >= maxScroll) {
          nextOffset = 0;
        }

        _universityController.jumpTo(nextOffset);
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
  // HELPERS
  // =========================================================

  bool get _isDark => ThemeController.isDark;

  Color get _background =>
      _isDark ? darkBackground : lightBackground;

  Color get _card =>
      _isDark ? darkCard : lightCard;

  Color get _primaryText =>
      _isDark ? whiteText : darkText;

  Color get _secondaryText =>
      _isDark ? mutedText : const Color(0xFF526079);

  Color get _borderColor =>
      _isDark
          ? Colors.white.withOpacity(0.09)
          : const Color(0xFFDCE4F2);

  Color get _surfaceColor =>
      _isDark
          ? const Color(0xFF090F20)
          : const Color(0xFFEEF4FC);

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  Future<void> _callAgent() async {
    final uri = Uri.parse('tel:$phoneNumber');

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, mode, child) {
        return Scaffold(
          backgroundColor: _background,

          drawer: const AppDrawer(
            currentPage: 'Study in Lithuania',
          ),

          appBar: AppBar(
            elevation: 0,
            backgroundColor: _background,
            surfaceTintColor: Colors.transparent,
            iconTheme: IconThemeData(
              color: _primaryText,
            ),
            title: Text(
              'Study in Lithuania',
              style: TextStyle(
                color: _primaryText,
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
            actions: [
              IconButton(
                tooltip: _isDark
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                onPressed: ThemeController.toggleTheme,
                icon: Icon(
                  _isDark
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  color: neonBlue,
                ),
              ),
              IconButton(
                tooltip: 'Call Agent',
                onPressed: _callAgent,
                icon: const Icon(
                  Icons.call_rounded,
                  color: neonBlue,
                ),
              ),
              IconButton(
                tooltip: 'Contact',
                onPressed: () {
                  _openUrl(whatsappChannel);
                },
                icon: const Icon(
                  Icons.contact_support_rounded,
                  color: neonPurple,
                ),
              ),
            ],
          ),

          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: neonBlue,
            foregroundColor: Colors.black,
            elevation: 12,
            onPressed: _callAgent,
            icon: const Icon(Icons.call_rounded),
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
                child: _NeonBackground(),
              ),

              Positioned.fill(
                child: SafeArea(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildHero(),
                        _buildWhyLithuania(),
                        _buildQuickRequirements(),
                        _buildProcessSections(),
                        _buildUniversities(),
                        _buildContactSection(),
                        _buildOffices(),
                        _buildFooter(),
                        const SizedBox(height: 110),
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

  // =========================================================
  // HERO
  // =========================================================

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        28,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: _card.withOpacity(_isDark ? 0.82 : 0.96),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: neonBlue.withOpacity(0.25),
          ),
          boxShadow: [
            BoxShadow(
              color: neonBlue.withOpacity(0.08),
              blurRadius: 35,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  height: 245,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _networkImage(
                        lithuaniaHeroImage,
                        fit: BoxFit.cover,
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.72),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        bottom: 18,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.55),
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: neonBlue.withOpacity(0.45),
                            ),
                          ),
                          child: const Text(
                            '🇱🇹  LITHUANIA',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.centerLeft,
                child: _sectionLabel(
                  'BACHELOR’S & MASTER’S PROGRAMS',
                ),
              ),

              const SizedBox(height: 12),

              Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: _primaryText,
                      fontSize: 38,
                      height: 1.05,
                      fontWeight: FontWeight.w900,
                    ),
                    children: const [
                      TextSpan(text: 'Study in\n'),
                      TextSpan(
                        text: 'Lithuania',
                        style: TextStyle(
                          color: neonBlue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Plan your European education journey with complete admission guidance, document preparation and visa/residence support.',
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 15.5,
                    height: 1.65,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _openUrl(whatsappChannel);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neonBlue,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(
                        Icons.arrow_forward_rounded,
                      ),
                      label: const Text(
                        'Start Application',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _scrollToRequirements();
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: neonBlue,
                        side: BorderSide(
                          color: neonBlue.withOpacity(0.55),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                      ),
                      label: const Text(
                        'Requirements',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: _infoChip(
                      icon: Icons.school_rounded,
                      title: 'Bachelor’s & Master’s',
                      subtitle: 'European programs',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _infoChip(
                      icon: Icons.badge_rounded,
                      title: 'D Visa / TRP',
                      subtitle: 'Study pathway',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _scrollToRequirements() {
    // The requirements section is naturally below the hero.
    // This intentionally uses a short delayed scroll for smooth UX.
    Future.delayed(
      const Duration(milliseconds: 100),
          () {
        if (!mounted) return;

        Scrollable.ensureVisible(
          _requirementsKey.currentContext!,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeOutCubic,
        );
      },
    );
  }

  final GlobalKey _requirementsKey = GlobalKey();

  // =========================================================
  // WHY LITHUANIA
  // =========================================================

  Widget _buildWhyLithuania() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 14,
      ),
      child: Column(
        children: [
          _sectionHeader(
            eyebrow: 'WHY LITHUANIA',
            title: 'A Smooth Path Into Europe',
            description:
            'Transparent planning, European education and guidance from application to your study journey.',
          ),

          const SizedBox(height: 18),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _advantages.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.91,
            ),
            itemBuilder: (context, index) {
              return _advantageCard(
                _advantages[index],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _advantageCard(_AdvantageItem item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _card.withOpacity(_isDark ? 0.84 : 0.97),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: _borderColor,
        ),
        boxShadow: [
          BoxShadow(
            color: neonPurple.withOpacity(0.06),
            blurRadius: 22,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: neonBlue.withOpacity(0.11),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: neonBlue.withOpacity(0.22),
              ),
            ),
            child: Icon(
              item.icon,
              color: neonBlue,
              size: 24,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            item.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: Text(
              item.description,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 12.5,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // QUICK REQUIREMENTS
  // =========================================================

  Widget _buildQuickRequirements() {
    return Container(
      key: _requirementsKey,
      width: double.infinity,
      margin: const EdgeInsets.only(
        top: 22,
        bottom: 12,
      ),
      padding: const EdgeInsets.fromLTRB(
        18,
        30,
        18,
        30,
      ),
      color: _surfaceColor.withOpacity(
        _isDark ? 0.55 : 0.72,
      ),
      child: Column(
        children: [
          _sectionHeader(
            eyebrow: 'QUICK REQUIREMENTS SNAPSHOT',
            title: 'Everything at a Glance',
            description:
            'The essentials before you start your Lithuania application.',
          ),

          const SizedBox(height: 20),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.22,
            children: [
              _requirementCard(
                'Degree Levels',
                'Bachelor’s & Master’s',
                'Recognized Lithuanian universities',
                Icons.school_rounded,
              ),
              _requirementCard(
                'Language',
                'IELTS / MOI',
                'Language evidence according to programme',
                Icons.translate_rounded,
              ),
              _requirementCard(
                'Visa / Residence',
                'D Visa + TRP',
                'International student pathway',
                Icons.badge_rounded,
              ),
              _requirementCard(
                'Region',
                'EU / Schengen',
                'European study destination',
                Icons.public_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _requirementCard(
      String label,
      String title,
      String description,
      IconData icon,
      ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: neonPurple,
            size: 25,
          ),
          const SizedBox(height: 9),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: neonBlue,
              fontSize: 9.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              description,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 11.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // PROCESS / CONTENT SECTIONS
  // =========================================================

  Widget _buildProcessSections() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 24,
      ),
      child: Column(
        children: [
          ..._processSections.map(
                (section) => _processSectionWidget(section),
          ),
        ],
      ),
    );
  }

  Widget _processSectionWidget(_ProcessSection section) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 22,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _card.withOpacity(
          _isDark ? 0.88 : 0.98,
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: _borderColor,
        ),
        boxShadow: [
          BoxShadow(
            color: neonBlue.withOpacity(0.035),
            blurRadius: 25,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 48,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: const LinearGradient(
                    colors: [
                      neonBlue,
                      neonPurple,
                    ],
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  section.number,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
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
                      section.eyebrow,
                      style: const TextStyle(
                        color: neonBlue,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      section.title,
                      style: TextStyle(
                        color: _primaryText,
                        fontSize: 21,
                        height: 1.15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            section.description,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 14,
              height: 1.55,
            ),
          ),

          const SizedBox(height: 18),

          ...section.items.map(
                (item) => _processItemWidget(item),
          ),
        ],
      ),
    );
  }

  Widget _processItemWidget(_ProcessItem item) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 11,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceColor.withOpacity(
          _isDark ? 0.75 : 0.62,
        ),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: neonPurple.withOpacity(0.10),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              item.icon,
              color: neonPurple,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                if (item.step != null) ...[
                  Text(
                    item.step!,
                    style: const TextStyle(
                      color: neonBlue,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 3),
                ],

                Text(
                  item.title,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  item.description,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 12.5,
                    height: 1.48,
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
  // UNIVERSITIES
  // =========================================================

  Widget _buildUniversities() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 10,
        bottom: 28,
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
            ),
            child: _sectionHeader(
              eyebrow: 'UNIVERSITIES IN LITHUANIA',
              title: 'Explore Your Options',
              description:
              'A selection of universities listed on the Study in Lithuania portal.',
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            height: 225,
            child: ListView.builder(
              controller: _universityController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
              ),
              itemCount: _universities.length,
              itemBuilder: (context, index) {
                return _universityCard(
                  _universities[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _universityCard(_UniversityItem university) {
    return Container(
      width: 275,
      margin: const EdgeInsets.only(
        right: 14,
      ),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: neonBlue.withOpacity(0.18),
        ),
        boxShadow: [
          BoxShadow(
            color: neonPurple.withOpacity(0.06),
            blurRadius: 22,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 54,
                width: 54,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  gradient: LinearGradient(
                    colors: [
                      neonBlue.withOpacity(0.16),
                      neonPurple.withOpacity(0.16),
                    ],
                  ),
                ),
                child: Icon(
                  university.icon,
                  color: neonBlue,
                  size: 28,
                ),
              ),

              const Spacer(),

              const Icon(
                Icons.arrow_outward_rounded,
                color: neonPurple,
              ),
            ],
          ),

          const Spacer(),

          Text(
            university.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _primaryText,
              fontSize: 16,
              height: 1.25,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 7),

          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: neonBlue,
                size: 15,
              ),
              const SizedBox(width: 4),
              Text(
                university.city,
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            university.programs,
            style: const TextStyle(
              color: neonPurple,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CONTACT
  // =========================================================

  Widget _buildContactSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        24,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              neonBlue.withOpacity(
                _isDark ? 0.12 : 0.08,
              ),
              neonPurple.withOpacity(
                _isDark ? 0.14 : 0.08,
              ),
            ],
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: neonBlue.withOpacity(0.22),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Text(
              'READY TO START?',
              style: TextStyle(
                color: neonBlue,
                fontWeight: FontWeight.w900,
                fontSize: 10,
                letterSpacing: 1.3,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Start Your Lithuania Application',
              style: TextStyle(
                color: _primaryText,
                fontSize: 25,
                fontWeight: FontWeight.w900,
              ),
            ),

            const SizedBox(height: 9),

            Text(
              'Get guidance for university selection, documents, admission and the visa/residence process.',
              style: TextStyle(
                color: _secondaryText,
                fontSize: 13.5,
                height: 1.55,
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                Expanded(
                  child: _contactButton(
                    icon: Icons.chat_rounded,
                    title: 'WhatsApp',
                    onTap: () {
                      _openUrl(whatsappChannel);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _contactButton(
                    icon: Icons.camera_alt_rounded,
                    title: 'Instagram',
                    onTap: () {
                      _openUrl(instagram);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: _contactButton(
                icon: Icons.facebook_rounded,
                title: 'Facebook',
                onTap: () {
                  _openUrl(facebook);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: _primaryText,
        side: BorderSide(
          color: _borderColor,
        ),
        backgroundColor: _card.withOpacity(0.55),
        padding: const EdgeInsets.symmetric(
          vertical: 13,
          horizontal: 10,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      icon: Icon(
        icon,
        color: neonBlue,
        size: 19,
      ),
      label: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  // =========================================================
  // OFFICES
  // =========================================================

  Widget _buildOffices() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 15,
      ),
      child: Column(
        children: [
          _sectionHeader(
            eyebrow: 'OUR OFFICES',
            title: 'Visit ScholarshipHive',
            description:
            'Connect with our team for guidance about studying in Lithuania.',
          ),

          const SizedBox(height: 18),

          _officeCard(
            city: 'Lahore',
            address:
            '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan',
          ),

          _officeCard(
            city: 'Islamabad',
            address:
            '2- P3CF+4CM Islamabad, Pakistan',
          ),

          _officeCard(
            city: 'Minchinabad',
            address:
            '5H68+WMC Minchinabad, Pakistan',
          ),
        ],
      ),
    );
  }

  Widget _officeCard({
    required String city,
    required String address,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 11,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _card,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: neonBlue.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.location_on_rounded,
              color: neonBlue,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  city,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  address,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 12,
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

  // =========================================================
  // FOOTER
  // =========================================================

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        25,
        18,
        0,
      ),
      child: Column(
        children: [
          Container(
            height: 1,
            color: _borderColor,
          ),

          const SizedBox(height: 18),

          const Text(
            'SCHOLARSHIPHIVE EDUTANCY',
            style: TextStyle(
              color: neonBlue,
              fontWeight: FontWeight.w900,
              fontSize: 11,
              letterSpacing: 1.5,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Study in Lithuania • Admissions • Guidance • Visa Support',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 11.5,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            '© 2026 ScholarshipHive Edutancy',
            style: TextStyle(
              color: _secondaryText.withOpacity(0.75),
              fontSize: 10.5,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // COMMON UI
  // =========================================================

  Widget _sectionHeader({
    required String eyebrow,
    required String title,
    required String description,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(eyebrow),

        const SizedBox(height: 9),

        Text(
          title,
          style: TextStyle(
            color: _primaryText,
            fontSize: 27,
            height: 1.12,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          description,
          style: TextStyle(
            color: _secondaryText,
            fontSize: 13.5,
            height: 1.55,
          ),
        ),
      ],
    );
  }

  Widget _sectionLabel(String text) {
    return Row(
      children: [
        Container(
          height: 7,
          width: 7,
          decoration: const BoxDecoration(
            color: neonBlue,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(
              color: neonBlue,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _infoChip({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _surfaceColor.withOpacity(0.65),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: neonPurple,
            size: 21,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 9.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _networkImage(
      String url, {
        BoxFit fit = BoxFit.cover,
      }) {
    return Image.network(
      url,
      fit: fit,
      loadingBuilder:
          (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }

        return Container(
          color: _surfaceColor,
          alignment: Alignment.center,
          child: const CircularProgressIndicator(
            color: neonBlue,
            strokeWidth: 2,
          ),
        );
      },
      errorBuilder:
          (context, error, stackTrace) {
        return Container(
          color: _surfaceColor,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.landscape_rounded,
                color: neonBlue,
                size: 42,
              ),
              const SizedBox(height: 8),
              Text(
                'Lithuania',
                style: TextStyle(
                  color: _primaryText,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// =============================================================
// DATA MODELS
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

class _UniversityItem {
  final String name;
  final String city;
  final String programs;
  final IconData icon;

  const _UniversityItem({
    required this.name,
    required this.city,
    required this.programs,
    required this.icon,
  });
}

// =============================================================
// ANIMATED NEON BACKGROUND
// =============================================================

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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _NeonPainter(
            progress: _controller.value,
            isDark: ThemeController.isDark,
          ),
        );
      },
    );
  }
}

class _NeonPainter extends CustomPainter {
  final double progress;
  final bool isDark;

  _NeonPainter({
    required this.progress,
    required this.isDark,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final paint = Paint();

    final backgroundColor = isDark
        ? const Color(0xFF050816)
        : const Color(0xFFF6F9FF);

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = backgroundColor,
    );

    // ---------------------------------------------------------
    // SOFT GLOWS
    // ---------------------------------------------------------

    final cyanGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF00E5FF)
              .withOpacity(isDark ? 0.085 : 0.055),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * 0.15,
            size.height * 0.16,
          ),
          radius: 260,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * 0.15,
        size.height * 0.16,
      ),
      260,
      cyanGlow,
    );

    final purpleGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF8B5CF6)
              .withOpacity(isDark ? 0.075 : 0.045),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * 0.85,
            size.height * 0.34,
          ),
          radius: 280,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * 0.85,
        size.height * 0.34,
      ),
      280,
      purpleGlow,
    );

    // ---------------------------------------------------------
    // GRID
    // ---------------------------------------------------------

    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5
      ..color = isDark
          ? Colors.white.withOpacity(0.025)
          : const Color(0xFF71809B)
          .withOpacity(0.035);

    const double gridSize = 42;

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

    // ---------------------------------------------------------
    // FLOATING DOTS / STARS
    // ---------------------------------------------------------

    final random = math.Random(77);

    for (int i = 0; i < 95; i++) {
      final x = random.nextDouble() * size.width;

      final baseY =
          random.nextDouble() * size.height;

      final movement =
          math.sin(
            (progress * math.pi * 2) +
                i * 0.47,
          ) *
              8;

      final y = baseY + movement;

      final radius =
          0.45 + random.nextDouble() * 1.45;

      final alpha =
          0.10 + random.nextDouble() * 0.25;

      paint
        ..style = PaintingStyle.fill
        ..color = i.isEven
            ? const Color(0xFF00E5FF)
            .withOpacity(
          isDark ? alpha : alpha * 0.55,
        )
            : const Color(0xFF8B5CF6)
            .withOpacity(
          isDark ? alpha : alpha * 0.55,
        );

      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint,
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