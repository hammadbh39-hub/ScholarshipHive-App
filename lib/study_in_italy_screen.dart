import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInItalyScreen extends StatefulWidget {
  const StudyInItalyScreen({super.key});

  @override
  State<StudyInItalyScreen> createState() => _StudyInItalyScreenState();
}

class _StudyInItalyScreenState extends State<StudyInItalyScreen> {
  static const darkBackground = Color(0xFF050816);
  static const cardBackground = Color(0xFF0D1326);
  static const neonBlue = Color(0xFF00E5FF);
  static const neonPurple = Color(0xFF8B5CF6);
  static const textWhite = Color(0xFFF7FBFF);
  static const mutedText = Color(0xFFB9C7DE);

  bool get _isDark => ThemeController.isDark;

  Color get _cardColor => _isDark ? cardBackground : Colors.white;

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

  // =========================================================
  // STATS
  // =========================================================

  final List<_ItalyStat> _stats = const [
    _ItalyStat(
      value: '6',
      label: 'YEARS DURATION',
      icon: Icons.school_rounded,
    ),
    _ItalyStat(
      value: '20 hrs',
      label: 'WORK ALLOWED / WEEK',
      icon: Icons.work_history_rounded,
    ),
    _ItalyStat(
      value: '€14,000',
      label: 'MAX SCHOLARSHIP / YR',
      icon: Icons.workspace_premium_rounded,
    ),
    _ItalyStat(
      value: '12–14',
      label: 'TOP UNIVERSITIES',
      icon: Icons.account_balance_rounded,
    ),
  ];

  // =========================================================
  // WHY CHOOSE ITALY
  // =========================================================

  final List<_AdvantageItem> _advantages = const [
    _AdvantageItem(
      icon: Icons.workspace_premium_rounded,
      title: 'Scholarship: €7,000–€14,000',
      description:
      'Awarded every year based on academic merit and financial need at public Italian universities.',
    ),
    _AdvantageItem(
      icon: Icons.work_rounded,
      title: 'Legal Part-Time Work',
      description:
      'Work up to 20 hours per week during studies to help support your living expenses.',
    ),
    _AdvantageItem(
      icon: Icons.timelapse_rounded,
      title: 'Post-Study Work Visa',
      description:
      'Stay in Italy for up to 2 years after graduation to gain valuable professional experience.',
    ),
    _AdvantageItem(
      icon: Icons.verified_user_rounded,
      title: 'Permanent Residency',
      description:
      'Apply for permanent residency after 5 years of legal residence in Italy.',
    ),
  ];

  // =========================================================
  // ITALY PROCESS CONTENT
  // =========================================================

  final List<_ProcessSection> _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow: 'ELIGIBILITY & REQUIRED DOCUMENTS',
      title: 'Eligibility & Required Documents',
      description:
      'A complete document set and IMAT score are the foundation of a strong Italian MBBS application.',
      items: [
        _ProcessItem(
          icon: Icons.folder_copy_rounded,
          title: 'Required Documents',
          description:
          'Matric certificate and result card\n'
              'Intermediate (FSc) certificate and result card\n'
              '2 recommendation letters\n'
              'English proficiency letter (IELTS optional)\n'
              'Updated CV / Resume',
        ),
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Eligibility',
          description:
          'IMAT entrance test\n'
              'FSc Pre-Medical or equivalent\n'
              'Bank statement (6 months)\n'
              'IELTS not mandatory',
        ),
        _ProcessItem(
          icon: Icons.info_outline_rounded,
          title: 'Program Notes',
          description:
          'Admission can be secured on transcripts if you graduate before July 2027. Bachelor’s degree is required when applying for the visa.',
        ),
      ],
    ),

    _ProcessSection(
      number: '2',
      eyebrow: 'APPLICATION PROCESS TO STUDY IN ITALY',
      title: 'Application Process to Study in Italy',
      description:
      'Six stages take you from pre-enrolment to boarding your flight to Italy. Study in Italy with a clear admission pathway designed for international students.',
      items: [
        _ProcessItem(
          icon: Icons.app_registration_rounded,
          title: '1. Apply for Pre-Enrolment',
          description:
          'Submit your documents to begin the university application process.',
        ),
        _ProcessItem(
          icon: Icons.assignment_rounded,
          title: '2. Sit the IMAT Test',
          description:
          'International Medical Admissions Test — total 90 points.',
        ),
        _ProcessItem(
          icon: Icons.workspace_premium_rounded,
          title: '3. Apply for Scholarship',
          description:
          'Regional scholarship in the €7,000–€14,000 range.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: '4. Prepare Bank Statement',
          description:
          'PKR 33–35 Lac, maintained for 6 months for visa purposes.',
        ),
        _ProcessItem(
          icon: Icons.flight_takeoff_rounded,
          title: '5. Apply for Student Visa',
          description:
          'Submit your Italian Student Visa (Type-D) application.',
        ),
        _ProcessItem(
          icon: Icons.flight_rounded,
          title: '6. Fly to Italy',
          description:
          'Travel to Italy and begin your MBBS journey.',
        ),
      ],
    ),

    _ProcessSection(
      number: '3',
      eyebrow: 'CONSULTANCY FEE — WHAT’S INCLUDED',
      title: 'Consultancy Fee — What’s Included',
      description:
      'Two instalments cover admission, scholarship, and visa file support.',
      items: [
        _ProcessItem(
          icon: Icons.support_agent_rounded,
          title: 'What This Covers',
          description:
          '✓ Full admission application assistance\n'
              '✓ Pre-enrolment support and guidance\n'
              '✓ Scholarship application assistance\n'
              '✓ Student visa file preparation',
        ),
      ],
    ),

    _ProcessSection(
      number: '4',
      eyebrow: 'REFUND POLICY',
      title: 'Refund Policy – Your Money Is Protected',
      description:
      'A transparent, commitment-based service — we only succeed when you succeed.',
      items: [
        _ProcessItem(
          icon: Icons.currency_exchange_rounded,
          title: '90% Refund Guaranteed',
          description:
          'If we are unable to secure your university admission, 90% of the total consultancy fee will be refunded to you.',
        ),
        _ProcessItem(
          icon: Icons.handshake_rounded,
          title: 'Transparent, Commitment-Based Service',
          description:
          'Our refund policy reflects our confidence in what we do — full end-to-end support from admission to visa.',
        ),
      ],
    ),

    _ProcessSection(
      number: '5',
      eyebrow: 'COMPLETE PROCESS TO STUDY IN ITALY',
      title: 'Complete Process to Study in Italy',
      description:
      'Twelve stages, from choosing your university to your first part-time job in Italy. Choosing to Study in Italy is more than gaining a degree—it is an opportunity to experience European education, build international experience, and prepare for your future career. Our team supports students throughout the admission, scholarship, and visa process.',
      items: [
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Decide Your Degree & University',
          description:
          'Public or private, English- or Italian-taught. Popular picks: Bologna, Padua, Sapienza, Politecnico di Milano. Typical tuition €900–€4,000/yr.',
        ),
        _ProcessItem(
          icon: Icons.description_rounded,
          title: 'Prepare Required Documents',
          description:
          'Bachelor degree, transcripts, passport, CV, SOP, recommendation letters, and an English test if required.',
        ),
        _ProcessItem(
          icon: Icons.send_rounded,
          title: 'Apply To Universities',
          description:
          'Applications usually open November–May for the September intake. Apply to 3–5 universities.',
        ),
        _ProcessItem(
          icon: Icons.language_rounded,
          title: 'Pre-Enrolment On University',
          description:
          'After admission, complete pre-enrolment on the Universitaly portal — mandatory for visa processing.',
        ),
        _ProcessItem(
          icon: Icons.verified_rounded,
          title: 'Document Legalization & Translation',
          description:
          'HEC attestation, MOFA attestation, translation, and CIMEA/DOV — PKR 80,000–150,000.',
        ),
        _ProcessItem(
          icon: Icons.home_work_rounded,
          title: 'Secure Accommodation',
          description:
          'University dorm, shared apartment, or private studio. Shared room €250–€500, single room €350–€700/month.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: 'Financial Proof For Visa',
          description:
          'Around €6,000–€7,000 in bank statement, plus sponsor documents, income proof, and affidavit.',
        ),
        _ProcessItem(
          icon: Icons.credit_card_rounded,
          title: 'Apply For Italian Student Visa',
          description:
          'Type D visa needs admission letter, university summary, passport, financial and accommodation proof.',
        ),
        _ProcessItem(
          icon: Icons.flight_takeoff_rounded,
          title: 'Book Flight To Italy',
          description:
          'One-way airfare PKR 180,000–400,000. Major arrival cities: Milan, Rome, Bologna.',
        ),
        _ProcessItem(
          icon: Icons.location_on_rounded,
          title: 'Initial Settlement In Italy',
          description:
          'Apply for Permesso di Soggiorno, open a bank account, buy a SIM, get transport card, and register at university.',
        ),
        _ProcessItem(
          icon: Icons.payments_rounded,
          title: 'Monthly Living Expenses',
          description:
          'Rent €300–€700, food €150–€300, transport €30–€50, utilities €50–€150. Monthly total around €700–€1,100.',
        ),
        _ProcessItem(
          icon: Icons.work_outline_rounded,
          title: 'Part-Time Work In Italy',
          description:
          'International students can work up to 20 hours/week. Average pay €7–€12/hour.',
        ),
      ],
    ),

    _ProcessSection(
      number: '6',
      eyebrow: 'ADMISSION CONSENT – COMPANY FEE STRUCTURE',
      title: 'Admission Consent – Company Fee Structure',
      description:
      'For clients signing the Italy Admission Consent Form, the consultancy fee totals PKR 2,30,000, paid in three instalments.',
      items: [
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: 'Key Conditions',
          description:
          '✓ 90% of the advance is refundable only if admission isn’t secured by July 2027.\n'
              '✓ Payments are non-refundable if the client stops the process by choice.\n'
              '✓ Admission instalment due within 10 days of the offer letter.\n'
              '✓ Scholarship instalment unlocks portal & email credentials.\n'
              '✓ Fee covers advisory only — application, CIMEA, attestation, travel, and visa fees are separate.',
        ),
      ],
    ),
  ];

  // =========================================================
  // PARTNER UNIVERSITIES
  // =========================================================

  final List<_UniversityLogo> _universities = const [
    _UniversityLogo(
      name: 'University of Bologna',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Harvard-University.png',
    ),
    _UniversityLogo(
      name: 'University of Padua',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    ),
    _UniversityLogo(
      name: 'Sapienza University of Rome',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Oxford.png',
    ),
    _UniversityLogo(
      name: 'Politecnico di Milano',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Cambridge-scaled.png',
    ),
    _UniversityLogo(
      name: 'University of Milan',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Imperial-College-London-scaled.png',
    ),
    _UniversityLogo(
      name: 'University of Turin',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Tsinghua-University.png',
    ),
  ];

  // =========================================================
  // INIT
  // =========================================================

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

        final max = _universityController.position.maxScrollExtent;
        if (max <= 0) return;

        final next = _universityController.offset + 0.7;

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

  // =========================================================
  // URL HELPERS
  // =========================================================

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

  // =========================================================
  // NETWORK IMAGE
  // =========================================================

  Widget _networkImage(
      String url, {
        double? height,
        BoxFit fit = BoxFit.cover,
        BorderRadius? radius,
      }) {
    final borderRadius = radius ?? BorderRadius.circular(20);

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        width: double.infinity,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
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
        loadingBuilder: (context, child, progress) {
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
                color: neonBlue,
                strokeWidth: 2,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 2,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: neonBlue,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: neonBlue.withOpacity(.65),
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
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.7,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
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
              fontWeight: FontWeight.w800,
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

  // =========================================================
  // SECTION CARD
  // =========================================================

  Widget _sectionCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _isDark
            ? cardBackground.withOpacity(.42)
            : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: child,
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
        32,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 820;

          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 2,
                    decoration: BoxDecoration(
                      color: neonBlue,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'STUDY MBBS IN ITALY',
                    style: TextStyle(
                      color: neonBlue,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    neonBlue,
                    neonPurple,
                  ],
                ).createShader(bounds),
                child: const Text(
                  'Fully funded\n'
                      'scholarship\n'
                      'opportunity',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    height: .98,
                    letterSpacing: -1.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Study in Italy through a 6-year, English-taught MBBS pathway at top-ranked public universities, with scholarships covering up to €14,000 per year, work opportunities during your studies, and post-study options.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'At ScholarshipHive Edutancy, we handle admission, scholarship guidance, and visa preparation so you can focus on your future.',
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
                    child: ElevatedButton.icon(
                      onPressed: _contactUs,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neonBlue,
                        foregroundColor: darkBackground,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      icon: const Icon(
                        Icons.chat_rounded,
                        size: 18,
                      ),
                      label: const Text(
                        'Contact Us ↗',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: _callAgent,
                    tooltip: 'Call Agent',
                    style: IconButton.styleFrom(
                      backgroundColor:
                      neonPurple.withOpacity(.16),
                      side: BorderSide(
                        color: neonPurple.withOpacity(.45),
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
                    'Up to €14,000 scholarship',
                    'Merit and need-based opportunities',
                  ),
                  _miniInfo(
                    '20 hours/week work',
                    'Legal part-time work during studies',
                  ),
                ],
              ),
            ],
          );

          final image = Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: neonBlue.withOpacity(.35),
              ),
              boxShadow: [
                BoxShadow(
                  color: neonBlue.withOpacity(.16),
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: neonPurple.withOpacity(.12),
                  blurRadius: 50,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: _networkImage(
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/italy1.png',
              radius: BorderRadius.circular(26),
              fit: BoxFit.cover,
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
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

  // =========================================================
  // MINI INFO
  // =========================================================

  Widget _miniInfo(
      String strong,
      String small,
      ) {
    return Container(
      width: 270,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: _isDark
            ? Colors.white.withOpacity(.03)
            : const Color(0xFFEAF4FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: neonBlue.withOpacity(.14),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strong,
            style: TextStyle(
              color: _primaryText,
              fontWeight: FontWeight.w700,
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

  // =========================================================
  // STATS
  // =========================================================

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child: _sectionCard(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900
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
              children: _stats
                  .map(
                    (stat) => SizedBox(
                  width: width,
                  child: _statCard(stat),
                ),
              )
                  .toList(),
            );
          },
        ),
      ),
    );
  }

  Widget _statCard(_ItalyStat stat) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _cardColor,
            _isDark
                ? neonPurple.withOpacity(.05)
                : const Color(0xFFF8FBFF),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: neonBlue.withOpacity(.16),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: neonBlue.withOpacity(.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: neonBlue.withOpacity(.22),
              ),
            ),
            child: Icon(
              stat.icon,
              color: neonBlue,
              size: 23,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) =>
                      const LinearGradient(
                        colors: [
                          neonBlue,
                          neonPurple,
                        ],
                      ).createShader(bounds),
                  child: Text(
                    stat.value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  stat.label,
                  style: TextStyle(
                    color: _secondaryText,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: .6,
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
  // ADVANTAGES
  // =========================================================

  Widget _buildAdvantages() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        34,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              eyebrow: 'WHY CHOOSE ITALY',
              title:
              'The advantages of studying MBBS in Italy.',
              description:
              'Merit and need-based scholarships, legal part-time work, and a clear route to permanent residency.',
            ),
            const SizedBox(height: 22),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 900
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
                      child: _advantageCard(item),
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

  Widget _advantageCard(_AdvantageItem item) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _cardColor,
            _isDark
                ? neonPurple.withOpacity(.05)
                : const Color(0xFFF8FBFF),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: neonBlue.withOpacity(.16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: neonBlue.withOpacity(.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: neonBlue.withOpacity(.2),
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
              fontWeight: FontWeight.w800,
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

  // =========================================================
  // PROCESS SECTION
  // =========================================================

  Widget _buildProcessSection(
      _ProcessSection section,
      int index,
      ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [
                        neonBlue,
                        neonPurple,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: neonBlue.withOpacity(.2),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: Text(
                    section.number,
                    style: const TextStyle(
                      color: darkBackground,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _sectionHeader(
                    eyebrow: section.eyebrow,
                    title: section.title,
                    description: section.description,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...List.generate(
              section.items.length,
                  (itemIndex) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom:
                    itemIndex ==
                        section.items.length - 1
                        ? 0
                        : 12,
                  ),
                  child: _processCard(
                    section.items[itemIndex],
                    accentIndex: index + itemIndex,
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
    accentIndex.isEven ? neonBlue : neonPurple;

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: _softSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: accent.withOpacity(.17),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: accent.withOpacity(.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: accent.withOpacity(.22),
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
                    height: 1.35,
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

  // =========================================================
  // COST BREAKDOWN
  // =========================================================

  Widget _buildCostBreakdown() {
    const rows = [
      ['IELTS', 'PKR 80,000'],
      ['University applications', 'PKR 100,000'],
      ['Attestation & Translation', 'PKR 120,000'],
      ['CIMEA/DOV', 'PKR 90,000'],
      ['Visa & Insurance', 'PKR 80,000'],
      ['Flight', 'PKR 300,000'],
      ['Initial accommodation', 'PKR 400,000'],
      ['Tuition fee', 'PKR 400,000 – 1,200,000'],
      [
        'Living expenses (first 3 months)',
        'PKR 700,000 – 1,200,000',
      ],
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        0,
        18,
        28,
      ),
      child: _sectionCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeader(
              eyebrow: 'ESTIMATED TOTAL COST',
              title:
              'Estimated Total Cost of Relocating',
              description:
              'A rough budget breakdown to help you plan your move to Italy from Pakistan.',
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(18),
                border: Border.all(
                  color: _borderColor,
                ),
              ),
              clipBehavior:
              Clip.antiAlias,
              child: Column(
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      gradient:
                      const LinearGradient(
                        colors: [
                          neonBlue,
                          neonPurple,
                        ],
                      ),
                    ),
                    child: const Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Category',
                            style:
                            TextStyle(
                              color:
                              Colors.white,
                              fontWeight:
                              FontWeight.w900,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            'Estimated Cost (PKR)',
                            textAlign:
                            TextAlign.right,
                            style:
                            TextStyle(
                              color:
                              Colors.white,
                              fontWeight:
                              FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...List.generate(
                    rows.length,
                        (index) {
                      final row = rows[index];

                      return Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 14,
                        ),
                        decoration:
                        BoxDecoration(
                          color: index.isEven
                              ? _softSurface
                              : _cardColor,
                          border:
                          Border(
                            top:
                            BorderSide(
                              color:
                              _borderColor,
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Expanded(
                              child: Text(
                                row[0],
                                style:
                                TextStyle(
                                  color:
                                  _primaryText,
                                  fontSize:
                                  12.5,
                                  fontWeight:
                                  FontWeight.w700,
                                  height:
                                  1.45,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                row[1],
                                textAlign:
                                TextAlign
                                    .right,
                                style:
                                const TextStyle(
                                  color:
                                  neonBlue,
                                  fontSize:
                                  12.5,
                                  fontWeight:
                                  FontWeight.w800,
                                  height:
                                  1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Actual figures vary by university, city, and lifestyle — plan early and budget smartly for all expenses.',
              style: TextStyle(
                color: _secondaryText,
                fontSize: 12.5,
                height: 1.6,
              ),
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
    final displayUniversities = [
      ..._universities,
      ..._universities,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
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
              'OUR PARTNER UNIVERSITIES',
              title:
              'Our Partner Universities',
              description:
              'We collaborate with internationally recognized universities and guide students through the admission process.',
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
                const SizedBox(
                  width: 14,
                ),
                itemBuilder:
                    (context, index) {
                  final university =
                  displayUniversities[
                  index];

                  return Container(
                    width: 170,
                    padding:
                    const EdgeInsets.all(
                      14,
                    ),
                    decoration:
                    BoxDecoration(
                      color:
                      Colors.white
                          .withOpacity(.96),
                      borderRadius:
                      BorderRadius.circular(
                        18,
                      ),
                      border: Border.all(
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
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .center,
                      children: [
                        Expanded(
                          child:
                          _networkImage(
                            university.image,
                            fit:
                            BoxFit.contain,
                            radius:
                            BorderRadius
                                .zero,
                          ),
                        ),
                        const SizedBox(
                            height: 8),
                        Text(
                          university.name,
                          textAlign:
                          TextAlign.center,
                          maxLines: 2,
                          overflow:
                          TextOverflow
                              .ellipsis,
                          style:
                          const TextStyle(
                            color: Color(
                              0xFF12335A,
                            ),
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

  // =========================================================
  // CONTACT
  // =========================================================

  Widget _buildContact() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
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
              'Have questions about studying in Italy?',
              description:
              'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, for expert guidance on studying in Italy. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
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
                const EdgeInsets
                    .symmetric(
                  horizontal: 20,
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
                Icons.chat_bubble_rounded,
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
      padding: const EdgeInsets.fromLTRB(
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
              'Three office locations.',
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
                  const EdgeInsets.all(
                    15,
                  ),
                  decoration:
                  BoxDecoration(
                    color: _softSurface,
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
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      const Icon(
                        Icons
                            .location_on_rounded,
                        color: neonBlue,
                        size: 22,
                      ),
                      const SizedBox(
                          width: 10),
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
                      const SizedBox(
                          width: 10),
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
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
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
        border:
        Border(
          top: BorderSide(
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
              height: 14),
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
              height: 16),
          Row(
            children: [
              const Icon(
                Icons.phone_rounded,
                color:
                neonBlue,
                size: 18,
              ),
              const SizedBox(
                  width: 8),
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
      BuildContext context,
      ) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable:
      ThemeController.themeMode,
      builder:
          (context, themeMode, child) {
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
            'Study in Italy',
          ),

          appBar:
          AppBar(
            backgroundColor:
            currentAppBar,
            elevation:
            0,

            title:
            Text(
              'Study in Italy',
              style:
              TextStyle(
                color:
                currentTitleColor,
                fontWeight:
                FontWeight.w800,
              ),
            ),

            actions: [
              // =================================================
              // THEME TOGGLE
              // =================================================

              IconButton(
                onPressed:
                ThemeController
                    .toggleTheme,
                tooltip: isDark
                    ? 'Switch to Light Mode'
                    : 'Switch to Dark Mode',
                icon:
                Icon(
                  isDark
                      ? Icons
                      .light_mode_rounded
                      : Icons
                      .dark_mode_rounded,
                  color: isDark
                      ? neonBlue
                      : neonPurple,
                ),
              ),

              // =================================================
              // CALL
              // =================================================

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

              // =================================================
              // CONTACT
              // =================================================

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
                    // =================================================
                    // HERO
                    // =================================================

                    _buildHero(),

                    // =================================================
                    // STATS
                    // =================================================

                    _buildStats(),

                    // =================================================
                    // ADVANTAGES
                    // =================================================

                    _buildAdvantages(),

                    // =================================================
                    // MAIN PROCESS SECTIONS
                    // =================================================

                    ...List.generate(
                      _processSections.length,
                          (index) =>
                          _buildProcessSection(
                            _processSections[index],
                            index,
                          ),
                    ),

                    // =================================================
                    // COST
                    // =================================================

                    _buildCostBreakdown(),

                    // =================================================
                    // UNIVERSITIES
                    // =================================================

                    _buildUniversities(),

                    // =================================================
                    // CONTACT
                    // =================================================

                    _buildContact(),

                    // =================================================
                    // OFFICES
                    // =================================================

                    _buildOfficeMaps(),

                    // =================================================
                    // FOOTER
                    // =================================================

                    _buildFooter(),

                    const SizedBox(
                        height: 92),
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

class _ItalyStat {
  final String value;
  final String label;
  final IconData icon;

  const _ItalyStat({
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
    with SingleTickerProviderStateMixin {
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
                (context, child) {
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
        oldDelegate
            .isDark !=
            isDark;
  }
}