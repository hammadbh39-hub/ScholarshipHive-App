import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInGermanyScreen extends StatefulWidget {
  const StudyInGermanyScreen({super.key});

  @override
  State<StudyInGermanyScreen> createState() =>
      _StudyInGermanyScreenState();
}

class _StudyInGermanyScreenState
    extends State<StudyInGermanyScreen> {
  static const darkBackground = Color(0xFF050816);
  static const cardBackground = Color(0xFF0D1326);
  static const neonBlue = Color(0xFF00E5FF);
  static const neonPurple = Color(0xFF8B5CF6);
  static const textWhite = Color(0xFFF7FBFF);
  static const mutedText = Color(0xFFB9C7DE);

  bool get _isDark => ThemeController.isDark;

  Color get _pageBackground =>
      _isDark
          ? darkBackground
          : const Color(0xFFF4F9FF);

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

  final ScrollController _universityController =
  ScrollController();

  Timer? _universityTimer;

  // =========================================================
  // WHY CHOOSE GERMANY
  // =========================================================

  final List<_AdvantageItem> _advantages = const [
    _AdvantageItem(
      icon: Icons.account_balance_rounded,
      title: '€0 Tuition, Public Universities',
      description:
      'Most public universities charge no tuition. Students usually pay only a semester contribution of €150–€350.',
    ),
    _AdvantageItem(
      icon: Icons.work_history_rounded,
      title: '18-Month Job Seeker Visa',
      description:
      'Graduates receive up to 18 months to find employment after graduation and apply for long-term residency.',
    ),
    _AdvantageItem(
      icon: Icons.trending_up_rounded,
      title: 'Strong Job Market',
      description:
      'Engineering, IT, healthcare and research offer excellent salaries and career opportunities.',
    ),
    _AdvantageItem(
      icon: Icons.travel_explore_rounded,
      title: 'Schengen Zone Access',
      description:
      'Travel freely across 26 European countries with a valid German student residence permit.',
    ),
  ];

  // =========================================================
  // GERMANY CONTENT
  // =========================================================

  final List<_ProcessSection> _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow: 'SHORTLIST PROGRAMS & ELIGIBILITY',
      title: 'Shortlist Programs & Eligibility',
      description:
      'Research 6–8 suitable programs matching your academic background across 2,000+ English-taught courses.',
      items: [
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Master’s Programs',
          description:
          'Bachelor’s degree in a relevant field (min. 70% or 2.5 CGPA)\n'
              'IELTS 6.0–6.5 overall, no band below 5.5\n'
              'Close academic fit with the chosen program is essential\n'
              'GRE may be required at top universities (TUM, RWTH Aachen)',
        ),
        _ProcessItem(
          icon: Icons.menu_book_rounded,
          title: 'Bachelor’s Programs',
          description:
          'Minimum 13 years of schooling (FA/FSc/A-Levels) + 2 semesters\n'
              'No direct equivalent may require a Studienkolleg (foundation year)\n'
              'IELTS 6.0+ or German proficiency at B2/C1 level',
        ),
        _ProcessItem(
          icon: Icons.timeline_rounded,
          title: 'Study Gap Policy',
          description:
          'Study gaps are acceptable if supported by a valid gap letter or work/internship experience. There is no fixed year limit — each case is assessed individually by the university.',
        ),
      ],
    ),

    _ProcessSection(
      number: '2',
      eyebrow: 'IELTS / LANGUAGE TEST & APS',
      title: 'IELTS / Language Test & APS',
      description:
      'Book your language test early and secure your APS Certificate — both are essential before applying.',
      items: [
        _ProcessItem(
          icon: Icons.language_rounded,
          title: 'Language Test',
          description:
          'Book IELTS early — slots fill fast. Target 6.0–6.5 overall for English-taught programs.',
        ),
        _ProcessItem(
          icon: Icons.verified_user_rounded,
          title: 'APS Certificate',
          description:
          'Mandatory for all Pakistani students applying to German universities — obtain this alongside your language test.',
        ),
        _ProcessItem(
          icon: Icons.fact_check_rounded,
          title: 'Document Attestation',
          description:
          'Get transcripts attested by IBCC (Matric/Intermediate) and HEC (Bachelor’s) before submission.',
        ),
      ],
    ),

    _ProcessSection(
      number: '3',
      eyebrow: 'REQUIRED DOCUMENTS',
      title: 'Required Documents',
      description:
      'The complete document set needed for your university application and, later, your visa.',
      items: [
        _ProcessItem(
          icon: Icons.badge_rounded,
          title: 'Academic & Identity Documents',
          description:
          'Passport valid for at least 18 months, with signed page\n'
              'Passport-sized photographs, white background\n'
              'Matric (SSC) Certificate & Transcript — attested by IBCC\n'
              'Intermediate (HSSC) Certificate & Transcript — attested by IBCC\n'
              'Bachelor’s Degree & Transcripts — attested by HEC\n'
              'IELTS / TOEFL score report (within 2 years)\n'
              'APS Certificate',
        ),
        _ProcessItem(
          icon: Icons.description_rounded,
          title: 'Application Documents',
          description:
          'Statement of Purpose (SOP), tailored to the program\n'
              'Updated CV / Resume — Europass format preferred\n'
              '2 Letters of Recommendation (LOR)\n'
              'University application via uni-assist or direct portal',
        ),
        _ProcessItem(
          icon: Icons.folder_special_rounded,
          title: 'Visa-Stage Documents',
          description:
          'Admission Letter • Blocked Account Proof • Health Insurance • Accommodation Proof • Visa Form',
        ),
      ],
    ),

    _ProcessSection(
      number: '4',
      eyebrow: 'SUBMIT APPLICATIONS & RECEIVE OFFER',
      title: 'Submit Applications & Receive Offer',
      description:
      'Apply to multiple universities simultaneously, ahead of the intake deadlines.',
      items: [
        _ProcessItem(
          icon: Icons.calendar_month_rounded,
          title: 'Application Deadlines',
          description:
          'Winter Intake (October/November): 15 July\n'
              'Summer Intake (April/May): 15 January',
        ),
        _ProcessItem(
          icon: Icons.mark_email_read_rounded,
          title: 'Offer Letter',
          description:
          'Universities typically respond within 6–10 weeks. The acceptance letter confirms your course, start date, and semester contribution.',
        ),
      ],
    ),

    _ProcessSection(
      number: '5',
      eyebrow: 'OPEN BLOCKED ACCOUNT',
      title: 'Open Blocked Account',
      description:
      'A blocked account is required to prove you can cover your living costs before your visa is issued.',
      items: [
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          title: '€11,208',
          description:
          '€11,208 / year is required in the blocked account for proof of living costs.',
        ),
        _ProcessItem(
          icon: Icons.business_rounded,
          title: 'Accepted Providers',
          description:
          'Expatrio\n'
              'Fintiba\n'
              'Deutsche Bank',
        ),
      ],
    ),

    _ProcessSection(
      number: '6',
      eyebrow: 'APPLY FOR VISA',
      title: 'Apply for Visa',
      description:
      'National Visa (Type D) applications are made at the German consulate, with appointments booked online.',
      items: [
        _ProcessItem(
          icon: Icons.schedule_rounded,
          title: 'Consulate Appointment Waiting Times',
          description:
          'Book your appointment as early as possible after receiving your admission letter. Karachi usually has shorter waiting times than Islamabad.',
        ),
        _ProcessItem(
          icon: Icons.list_alt_rounded,
          title: 'Visa Steps',
          description:
          'Open blocked account & get health insurance\n'
              'Book visa appointment via consulate portal\n'
              'Attend interview with all required documents\n'
              'Pay visa fee: €75 (≈ PKR 25,000)\n'
              'Collect visa sticker & book flight after approval',
        ),
        _ProcessItem(
          icon: Icons.timer_rounded,
          title: '4–8 Weeks',
          description:
          'Visa processing time.',
        ),
      ],
    ),

    _ProcessSection(
      number: '7',
      eyebrow: 'COMPLETE COST BREAKDOWN',
      title: 'Complete Cost Breakdown',
      description:
      'Beyond the blocked account, budget roughly PKR 8 Lacs for pre-departure expenses.',
      items: [
        _ProcessItem(
          icon: Icons.payments_rounded,
          title: 'Pre-Departure Expenses',
          description:
          'IELTS Exam Fee: — / ~40,000 PKR\n'
              'HEC / IBCC Document Attestation: — / 15,000–25,000 PKR\n'
              'APS Certificate: — / ~15,000 PKR\n'
              'uni-assist / University Application Fee: €75 / ~25,000 PKR\n'
              'Student Visa Fee: €75 / ~25,000 PKR\n'
              'Semester Contribution (1st Semester): €150–350 / 50,000–120,000 PKR\n'
              'Flight Ticket (Pakistan → Germany): — / 1.5–2.5 Lacs PKR\n'
              'Health Insurance (per month): €80–120 / 30,000–50,000 PKR',
        ),
        _ProcessItem(
          icon: Icons.account_balance_rounded,
          title: 'Total Pre-Departure Budget',
          description:
          '~8 Lacs PKR',
        ),
      ],
    ),

    _ProcessSection(
      number: '8',
      eyebrow: 'MONTHLY LIVING COSTS & WORK RIGHTS',
      title: 'Monthly Living Costs & Work Rights',
      description:
      'Students can work part-time to help cover day-to-day expenses in Germany.',
      items: [
        _ProcessItem(
          icon: Icons.home_work_rounded,
          title: 'Monthly Living Expenses',
          description:
          'Rent (shared room / student dorm): €250–500\n'
              'Food & Groceries: €150–250\n'
              'Public Transport: Included in semester fee\n'
              'Health Insurance: €80–120\n'
              'Personal / Miscellaneous: €100–150\n'
              'TOTAL / MONTH: €700–€1,000',
        ),
        _ProcessItem(
          icon: Icons.work_rounded,
          title: 'Work Rights During Studies',
          description:
          'Allowed to work 20 hours/week, or 140 full days / 280 half-days per year\n'
              'Average student wage: €10–€15/hour (≈ PKR 3,500–5,200)\n'
              'No separate work permit needed for enrolled students',
        ),
        _ProcessItem(
          icon: Icons.currency_exchange_rounded,
          title: '€35,000–€55,000/yr',
          description:
          'Starting salary in engineering, IT & sciences.',
        ),
      ],
    ),

    _ProcessSection(
      number: '9',
      eyebrow: 'TRAVEL & AFTER ARRIVAL',
      title: 'Travel & After Arrival',
      description:
      'Your first week in Germany sets up everything from banking to your transport pass.',
      items: [
        _ProcessItem(
          icon: Icons.flight_rounded,
          title: 'Before Departure',
          description:
          'Book flight & accommodation\n'
              'Do not purchase flight tickets before visa approval\n'
              'Travel to Germany & enroll at your university',
        ),
        _ProcessItem(
          icon: Icons.checklist_rounded,
          title: 'First Week Checklist',
          description:
          'Register your address at the local Bürgeramt (Anmeldung)\n'
              'Enroll & pay the semester contribution\n'
              'Open a German bank account (N26, DKB, Sparkasse)\n'
              'Activate statutory health insurance (TK or AOK)\n'
              'Get a local SIM card & activate your transport pass',
        ),
      ],
    ),

    _ProcessSection(
      number: '10',
      eyebrow: 'INTAKES & APPLICATION TIMELINE',
      title: 'Intakes & Application Timeline',
      description:
      'Two intakes a year — start preparing 10–12 months in advance and apply to 6–8 universities.',
      items: [
        _ProcessItem(
          icon: Icons.ac_unit_rounded,
          title: '❄ Winter Intake (October / November)',
          description:
          '15 July',
        ),
        _ProcessItem(
          icon: Icons.wb_sunny_rounded,
          title: '☀ Summer Intake (April / May)',
          description:
          '15 January',
        ),
      ],
    ),
  ];

  // =========================================================
  // PARTNER UNIVERSITIES
  // =========================================================

  final List<_UniversityLogo> _universities = const [
    _UniversityLogo(
      name: 'Harvard University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Harvard-University.png',
    ),
    _UniversityLogo(
      name: 'MIT',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    ),
    _UniversityLogo(
      name: 'Oxford',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Oxford.png',
    ),
    _UniversityLogo(
      name: 'Cambridge',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Cambridge-scaled.png',
    ),
    _UniversityLogo(
      name: 'Imperial College London',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Imperial-College-London-scaled.png',
    ),
    _UniversityLogo(
      name: 'Tsinghua University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Tsinghua-University.png',
    ),
    _UniversityLogo(
      name: 'Monash University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/monash-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'Peking University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/peking-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'Princeton University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/princeton-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'University of Edinburgh',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/university-of-edinburgh-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'Australian National University',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/australian-national-university-seeklogo.png',
    ),
    _UniversityLogo(
      name: 'University of Sydney',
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

  // =========================================================
  // URL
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
    const url =
        'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

    await _launch(Uri.parse(url));
  }

  Future<void> _callAgent() async {
    await _launch(
      Uri.parse('tel:+923111101421'),
    );
  }

  Future<void> _openMap(String address) async {
    final encoded =
    Uri.encodeComponent(address);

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
    final borderRadius =
        radius ?? BorderRadius.circular(20);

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
            decoration:
            BoxDecoration(
              borderRadius:
              borderRadius,
              color: _cardColor,
              border: Border.all(
                color:
                neonBlue.withOpacity(.25),
              ),
            ),
            child: const Icon(
              Icons
                  .image_not_supported_outlined,
              color: neonBlue,
              size: 44,
            ),
          );
        },
        loadingBuilder:
            (context, child, progress) {
          if (progress == null) {
            return child;
          }

          return Container(
            width: double.infinity,
            height: height,
            decoration:
            BoxDecoration(
              color: _cardColor,
              borderRadius:
              borderRadius,
            ),
            child: const Center(
              child:
              CircularProgressIndicator(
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
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 2,
              margin:
              const EdgeInsets.only(
                right: 10,
              ),
              decoration: BoxDecoration(
                color: neonBlue,
                borderRadius:
                BorderRadius.circular(
                  10,
                ),
                boxShadow: [
                  BoxShadow(
                    color: neonBlue
                        .withOpacity(.65),
                    blurRadius: 9,
                  ),
                ],
              ),
            ),
            Text(
              eyebrow,
              style:
              const TextStyle(
                color: neonBlue,
                fontSize: 11,
                fontWeight:
                FontWeight.w800,
                letterSpacing: 1.7,
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        ShaderMask(
          shaderCallback:
              (bounds) =>
              const LinearGradient(
                colors: [
                  neonBlue,
                  neonPurple,
                ],
              ).createShader(bounds),
          child: Text(
            title,
            style:
            const TextStyle(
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

  // =========================================================
  // CARD
  // =========================================================

  Widget _card({
    required Widget child,
    EdgeInsets padding =
    const EdgeInsets.all(20),
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius:
        BorderRadius.circular(22),
        border: Border.all(
          color: _borderColor,
        ),
        boxShadow: [
          if (!_isDark)
            BoxShadow(
              color:
              neonBlue.withOpacity(.06),
              blurRadius: 22,
              spreadRadius: 1,
            ),
          if (_isDark)
            BoxShadow(
              color:
              neonBlue.withOpacity(.07),
              blurRadius: 26,
              spreadRadius: 1,
            ),
        ],
      ),
      child: child,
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
                      BorderRadius
                          .circular(4),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'STUDY IN GERMANY',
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
                  'Tuition-free\n'
                      'education,\n'
                      'pathway to PR',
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
                'Germany offers €0 tuition at public universities, over 2,000 English-taught programs, and a strong job market in engineering, IT, healthcare and research.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'At ScholarshipHive Edutancy, we guide you through every stage—from university admission to visa approval and successful settlement in Germany.',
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
                      ElevatedButton
                          .styleFrom(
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
                          BorderRadius
                              .circular(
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
                    tooltip:
                    'Call Agent',
                    style:
                    IconButton.styleFrom(
                      backgroundColor:
                      neonPurple
                          .withOpacity(.16),
                      side: BorderSide(
                        color: neonPurple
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
                    '€0 public university tuition',
                    'Semester contribution €150–€350',
                  ),
                  _miniInfo(
                    '2,000+ English-taught programs',
                    'Engineering · IT · Healthcare · Research',
                  ),
                ],
              ),
            ],
          );

          final image = Container(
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
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/germany1.png',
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
                Expanded(
                  child: content,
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
      padding:
      const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration:
      BoxDecoration(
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

  // =========================================================
  // ADVANTAGES
  // =========================================================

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
              eyebrow:
              'WHY CHOOSE GERMANY',
              title:
              'The advantages of studying in Germany',
              description:
              'Tuition-free public universities, a strong job market, and a clear pathway to permanent residency.',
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
                        ((columns - 1) *
                            12)) /
                        columns;

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children:
                  _advantages
                      .map(
                        (item) =>
                        SizedBox(
                          width: width,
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
                ? neonPurple
                .withOpacity(.05)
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

  // =========================================================
  // SECTION CARD
  // =========================================================

  Widget _sectionCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(20),
      decoration:
      BoxDecoration(
        color: _isDark
            ? cardBackground
            .withOpacity(.42)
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
                    boxShadow: [
                      BoxShadow(
                        color: neonBlue
                            .withOpacity(.2),
                        blurRadius: 18,
                      ),
                    ],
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
                    title:
                    section.title,
                    description:
                    section.description,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...List.generate(
              section.items.length,
                  (itemIndex) {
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
                  child: _processCard(
                    section.items[
                    itemIndex],
                    accentIndex:
                    index + itemIndex,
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
  // PROCESS CARD
  // =========================================================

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
          color: accent.withOpacity(.17),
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
  // UNIVERSITIES
  // =========================================================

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
              'OUR PARTNER UNIVERSITIES',
              title:
              'Our Partner Universities',
              description:
              'We collaborate with internationally recognized universities to provide students with quality education opportunities and a smooth admission process.',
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
                    width: 160,
                    padding:
                    const EdgeInsets.all(
                      14,
                    ),
                    decoration:
                    BoxDecoration(
                      color: Colors.white
                          .withOpacity(.96),
                      borderRadius:
                      BorderRadius
                          .circular(
                        18,
                      ),
                      border: Border.all(
                        color: neonBlue
                            .withOpacity(.18),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: neonBlue
                              .withOpacity(.08),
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
                            color:
                            Color(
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
              'Have questions about studying in the Germany?',
              description:
              'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed:
              _contactUs,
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

  // =========================================================
  // SOCIAL BUTTON
  // =========================================================

  Widget _socialButton({
    required String image,
    required String label,
    required String url,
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
            fit:
            BoxFit.contain,
            radius:
            BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // OFFICE MAPS
  // =========================================================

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
                  const EdgeInsets.all(15),
                  decoration:
                  BoxDecoration(
                    color: _softSurface,
                    borderRadius:
                    BorderRadius.circular(
                      16,
                    ),
                    border: Border.all(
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
                        Icons.location_on_rounded,
                        color: neonBlue,
                        size: 22,
                      ),
                      const SizedBox(
                          width: 10),
                      Expanded(
                        child: Text(
                          address,
                          style: TextStyle(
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
                        onPressed: () =>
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
                            color: neonBlue
                                .withOpacity(.4),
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
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway. Contact us today to start your journey.',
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
          drawer:
          const AppDrawer(
            currentPage:
            'Study in Germany',
          ),
          appBar: AppBar(
            backgroundColor:
            currentAppBar,
            elevation: 0,
            title: Text(
              'Study in Germany',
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
                      ? Icons
                      .light_mode_rounded
                      : Icons
                      .dark_mode_rounded,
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
                icon: const Icon(
                  Icons.call_rounded,
                  color: neonBlue,
                ),
              ),
              IconButton(
                onPressed:
                _contactUs,
                tooltip:
                'Contact Us',
                icon: const Icon(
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
            icon: const Icon(
              Icons.call_rounded,
            ),
            label: const Text(
              'Call Agent',
              style: TextStyle(
                fontWeight:
                FontWeight.w800,
              ),
            ),
          ),
          body:
          _NeonBackground(
            isDark: isDark,
            child:
            SafeArea(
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

// =============================================================
// NEON PAINTER
// =============================================================

class _NeonPainter
    extends CustomPainter {
  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonPurple = Color(0xFF8B5CF6);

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
    Paint()..style = PaintingStyle.fill;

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
          neonBlue.withOpacity(
            isDark ? .10 : .035,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            glow1X,
            glow1Y,
          ),
          radius: 220,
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
          neonPurple.withOpacity(
            isDark ? .08 : .03,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            glow2X,
            glow2Y,
          ),
          radius: 260,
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
            neonBlue.withOpacity(
              .035,
            );

        canvas.drawCircle(
          Offset(
            baseX,
            baseY + move,
          ),
          random.nextDouble() * 1.5 +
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
          .withOpacity(.018)
          : neonBlue
          .withOpacity(.012)
      ..strokeWidth = 1;

    const double gridSize = 45;

    for (double x = 0;
    x < size.width;
    x += gridSize) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }

    for (double y = 0;
    y < size.height;
    y += gridSize) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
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