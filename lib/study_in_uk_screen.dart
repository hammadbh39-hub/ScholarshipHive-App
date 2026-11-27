import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

class StudyInUKScreen extends StatefulWidget {
  const StudyInUKScreen({super.key});

  @override
  State<StudyInUKScreen> createState() => _StudyInUKScreenState();
}

class _StudyInUKScreenState extends State<StudyInUKScreen> {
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

  final ScrollController _universityController = ScrollController();
  Timer? _universityTimer;

  // =========================================================
  // WHY CHOOSE US
  // =========================================================

  final List<_AdvantageItem> _advantages = const [
    _AdvantageItem(
      icon: Icons.groups_rounded,
      title: 'Experienced Team',
      description:
      'A knowledgeable team that has guided countless students through the UK study and visa process.',
    ),
    _AdvantageItem(
      icon: Icons.track_changes_rounded,
      title: 'Personalized Approach',
      description:
      'A roadmap tailored to your academic background, goals, and preferred destination.',
    ),
    _AdvantageItem(
      icon: Icons.verified_rounded,
      title: 'High Success Rate',
      description:
      'A proven track record of successful admissions, scholarships, and visa approvals.',
    ),
    _AdvantageItem(
      icon: Icons.handshake_rounded,
      title: 'Comprehensive Support',
      description:
      'End-to-end support, from enrollment guidance through post-visa-submission assistance.',
    ),
  ];

  // =========================================================
  // 5 STEP PROCESS
  // =========================================================

  final List<_ProcessSection> _processSections = const [
    _ProcessSection(
      number: '1',
      eyebrow: 'ENROLLMENT GUIDANCE',
      title: 'Enrollment Guidance',
      description:
      'We begin with understanding your goals and requirements before mapping out your options.',
      items: [
        _ProcessItem(
          icon: Icons.person_search_rounded,
          step: 'STEP 01',
          title: 'Understanding Your Goals',
          description:
          'We begin with a detailed one-on-one consultation to explore your academic background, subject interests, career aspirations, and preferred destinations — creating a personalized roadmap that matches your vision.',
        ),
        _ProcessItem(
          icon: Icons.rule_folder_rounded,
          step: 'STEP 02',
          title: 'Eligibility & Requirements Review',
          description:
          'We guide you through each university’s admission criteria, including academic prerequisites, language proficiency, and submission deadlines, so you avoid last-minute surprises.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_wallet_rounded,
          step: 'STEP 03',
          title: 'Financial Planning',
          description:
          'We break down tuition fees, living expenses, and additional costs, helping you choose the most budget-friendly yet high-quality options for your UK education.',
        ),
      ],
    ),
    _ProcessSection(
      number: '2',
      eyebrow: 'UNIVERSITY SELECTION',
      title: 'University Selection Guidance',
      description:
      'A strategic shortlist and the right course, matched to your academic profile, career goals, and budget.',
      items: [
        _ProcessItem(
          icon: Icons.badge_rounded,
          title: 'Student Profile Review',
          description:
          'Our experts assess your academic history, test scores, extracurricular activities, and personal interests to match your strengths with the right opportunities.',
        ),
        _ProcessItem(
          icon: Icons.checklist_rounded,
          title: 'Shortlisting Universities',
          description:
          'We compile a personalized list categorized as dream, match, and safe options, giving you a strategic mix of ambitious choices and reliable backups.',
        ),
        _ProcessItem(
          icon: Icons.school_rounded,
          title: 'Course Alignment',
          description:
          'We match programs to your skills, passions, and career objectives, ensuring the subject you study leads you toward your desired profession.',
        ),
        _ProcessItem(
          icon: Icons.price_check_rounded,
          title: 'Cost & Scholarship Analysis',
          description:
          'We compare tuition fees, cost of living, and available scholarships for each shortlisted institution so you can make a financially wise choice.',
        ),
        _ProcessItem(
          icon: Icons.event_note_rounded,
          title: 'Final Selection & Planning',
          description:
          'Once you’ve decided on your final university list, we help you prepare an application schedule with milestones for tests, documents, and deadlines.',
        ),
      ],
    ),
    _ProcessSection(
      number: '3',
      eyebrow: 'DOCUMENT PREPARATION',
      title: 'Document Preparation',
      description:
      'Every document is carefully reviewed and prepared to meet university and visa standards.',
      items: [
        _ProcessItem(
          icon: Icons.description_rounded,
          title: 'Academic Transcripts',
          description:
          'We help format your transcripts to meet the presentation and grading standards of each university, so admissions teams can easily evaluate your achievements.',
        ),
        _ProcessItem(
          icon: Icons.recommend_rounded,
          title: 'Recommendation Letters',
          description:
          'We guide your referees on what to highlight, ensuring the letters reflect your skills, character, and potential in the best light possible.',
        ),
        _ProcessItem(
          icon: Icons.language_rounded,
          title: 'Language Test Score Submissions',
          description:
          'We ensure your IELTS, TOEFL, or other language test results are sent to the right institutions on time, avoiding delays that could affect your application.',
        ),
        _ProcessItem(
          icon: Icons.edit_note_rounded,
          title: 'SOP Writing',
          description:
          'We craft a personalized Statement of Purpose that tells your unique story — why you chose your field, your long-term goals, and why you’re a strong fit for your chosen program.',
        ),
        _ProcessItem(
          icon: Icons.fact_check_rounded,
          title: 'Compliance Check',
          description:
          'Before submission, every document is reviewed to ensure it meets both university and visa standards, helping eliminate costly mistakes and avoidable delays.',
        ),
      ],
    ),
    _ProcessSection(
      number: '4',
      eyebrow: 'CAS GUIDANCE',
      title: 'CAS Guidance',
      description:
      'Preparation, verification, and follow-up to secure your Confirmation of Acceptance for Studies.',
      items: [
        _ProcessItem(
          icon: Icons.record_voice_over_rounded,
          title: 'CAS Interview Preparation',
          description:
          'We prepare you for your CAS interview with realistic mock sessions and detailed feedback, so you can confidently discuss your course, university, and study plans.',
        ),
        _ProcessItem(
          icon: Icons.verified_user_rounded,
          title: 'Document Verification',
          description:
          'We double-check every document against university requirements for CAS issuance, ensuring there are no missing details that could cause delays.',
        ),
        _ProcessItem(
          icon: Icons.mark_email_read_rounded,
          title: 'CAS Issuance Support',
          description:
          'Our team actively follows up with your university to secure your CAS promptly, minimizing waiting times and keeping your application moving forward.',
        ),
        _ProcessItem(
          icon: Icons.timeline_rounded,
          title: 'Progress Tracking',
          description:
          'You’ll receive regular updates on the status of your CAS until it is successfully issued, so there are no uncertainties along the way.',
        ),
      ],
    ),
    _ProcessSection(
      number: '5',
      eyebrow: 'VISA DOCUMENTATION & GUIDANCE',
      title: 'Visa Documentation & Guidance',
      description:
      'Complete support through submission, tracking, and any post-submission requests.',
      items: [
        _ProcessItem(
          icon: Icons.list_alt_rounded,
          title: 'Step-by-Step Application Management',
          description:
          'We guide you through every form and requirement, explaining each step so you can submit a complete and accurate visa application.',
        ),
        _ProcessItem(
          icon: Icons.account_balance_rounded,
          title: 'Financial Guidance',
          description:
          'We assist you in preparing bank statements, managing funds according to immigration rules, and ensuring timelines are strictly followed.',
        ),
        _ProcessItem(
          icon: Icons.folder_copy_rounded,
          title: 'Document Compilation',
          description:
          'We gather every required document — from your CAS to proof of accommodation — and arrange them in the correct format for visa submission.',
        ),
        _ProcessItem(
          icon: Icons.track_changes_rounded,
          title: 'Submission & Tracking',
          description:
          'Once your application is submitted, we track its progress and keep you informed, with proactive follow-up to address any potential issues quickly.',
        ),
        _ProcessItem(
          icon: Icons.support_agent_rounded,
          title: 'Post-Submission Assistance',
          description:
          'If the embassy requests additional documents or an interview, we prepare you thoroughly — from mock sessions to document resubmissions — until your visa is approved.',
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
  // LAUNCH URL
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
  // CONTACT US
  // =========================================================

  Future<void> _contactUs() async {
    const url =
        'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

    await _launch(Uri.parse(url));
  }

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> _callAgent() async {
    await _launch(
      Uri.parse('tel:+923111101421'),
    );
  }

  // =========================================================
  // OPEN MAP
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
        errorBuilder: (
            context,
            error,
            stackTrace,
            ) {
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
              const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: neonBlue,
                borderRadius:
                BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color:
                    neonBlue.withOpacity(.65),
                    blurRadius: 9,
                  ),
                ],
              ),
            ),
            Text(
              eyebrow,
              style: const TextStyle(
                color: neonBlue,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.7,
              ),
            ),
          ],
        ),

        const SizedBox(height: 13),

        ShaderMask(
          shaderCallback: (bounds) =>
              const LinearGradient(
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
              color: neonBlue.withOpacity(.05),
              blurRadius: 22,
              spreadRadius: 1,
            ),
          if (_isDark)
            BoxShadow(
              color: neonBlue.withOpacity(.07),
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

          final content =
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 24,
                    height: 2,
                    decoration: BoxDecoration(
                      color: neonBlue,
                      borderRadius:
                      BorderRadius.circular(
                        4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'STUDY IN UK',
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
                  'From\nconsultation\nto UK Visa',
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
                'At ScholarshipHive Edutancy, we know that studying abroad is not just an academic choice — it’s a life-defining decision. It represents your dreams, your ambitions, and your commitment to creating a future full of possibilities. This journey can feel overwhelming, but with the right guidance, it becomes an exciting and empowering process.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                'We stand beside you from the very first consultation until the moment you hold your visa in your hands — making sure every requirement is met, every deadline is respected, and every opportunity is maximized.',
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
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        neonBlue,
                        foregroundColor:
                        darkBackground,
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
                      icon:
                      const Icon(
                        Icons.chat_rounded,
                        size: 18,
                      ),
                      label:
                      const Text(
                        'Contact Us ↗',
                        style: TextStyle(
                          fontWeight:
                          FontWeight.w800,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 12,
                  ),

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
                        color:
                        neonPurple
                            .withOpacity(
                          .45,
                        ),
                      ),
                    ),
                    icon: const Icon(
                      Icons.call_rounded,
                      color: textWhite,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 22,
              ),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _miniInfo(
                    '5-step guided process',
                    'From enrollment to visa approval',
                  ),
                  _miniInfo(
                    'Lahore · Islamabad · Minchinabad',
                    'Three office locations',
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
              border: Border.all(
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
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color:
                  neonPurple.withOpacity(
                    .12,
                  ),
                  blurRadius: 50,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: _networkImage(
              'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/uk1.png',
              radius:
              BorderRadius.circular(
                26,
              ),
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
                const SizedBox(
                  width: 28,
                ),
                Expanded(
                  child: image,
                ),
              ],
            );
          }

          return Column(
            children: [
              content,
              const SizedBox(
                height: 24,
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
      width: 270,
      padding:
      const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color:
        _isDark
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
              'WHY CHOOSE US',
              title:
              'The advantages of working with us',
              description:
              'Expert guidance at every step, from your very first consultation to the day your UK visa is approved.',
            ),

            const SizedBox(
              height: 22,
            ),

            LayoutBuilder(
              builder:
                  (context, constraints) {
                final columns =
                constraints.maxWidth >=
                    900
                    ? 4
                    : constraints.maxWidth >=
                    560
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
      _AdvantageItem item,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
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
                .withOpacity(.05)
                : const Color(0xFFF8FBFF),
          ],
        ),
        borderRadius:
        BorderRadius.circular(
          20,
        ),
        border: Border.all(
          color:
          _borderColor,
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
              neonBlue.withOpacity(
                .08,
              ),
              borderRadius:
              BorderRadius.circular(
                14,
              ),
              border: Border.all(
                color:
                neonBlue.withOpacity(
                  .2,
                ),
              ),
            ),
            child: Icon(
              item.icon,
              color: neonBlue,
              size: 24,
            ),
          ),

          const SizedBox(
            height: 17,
          ),

          Text(
            item.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 17,
              fontWeight:
              FontWeight.w800,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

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
        color:
        _isDark
            ? cardBackground.withOpacity(.42)
            : Colors.white,
        borderRadius:
        BorderRadius.circular(
          28,
        ),
        border: Border.all(
          color:
          _borderColor,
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
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: Text(
                    section.number,
                    style:
                    const TextStyle(
                      color:
                      darkBackground,
                      fontWeight:
                      FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),

                const SizedBox(
                  width: 14,
                ),

                Expanded(
                  child:
                  _sectionHeader(
                    eyebrow:
                    section.eyebrow,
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
              height: 20,
            ),

            ...List.generate(
              section.items.length,
                  (itemIndex) =>
                  Padding(
                    padding:
                    EdgeInsets.only(
                      bottom:
                      itemIndex ==
                          section.items
                              .length -
                              1
                          ? 0
                          : 12,
                    ),
                    child:
                    _processCard(
                      section.items[
                      itemIndex],
                      accentIndex:
                      index +
                          itemIndex,
                    ),
                  ),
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
        BorderRadius.circular(
          18,
        ),
        border: Border.all(
          color:
          accent.withOpacity(
            .17,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment
            .start,
        children: [
          Container(
            width: 42,
            height: 42,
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
              border: Border.all(
                color:
                accent.withOpacity(
                  .22,
                ),
              ),
            ),
            child: Icon(
              item.icon,
              color: accent,
              size: 21,
            ),
          ),

          const SizedBox(
            width: 13,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                if (item.step !=
                    null) ...[
                  Text(
                    item.step!,
                    style:
                    TextStyle(
                      color: accent,
                      fontSize: 10,
                      fontWeight:
                      FontWeight
                          .w800,
                      letterSpacing:
                      1.3,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                ],

                Text(
                  item.title,
                  style:
                  TextStyle(
                    color: _primaryText,
                    fontSize: 15,
                    fontWeight:
                    FontWeight
                        .w800,
                    height: 1.35,
                  ),
                ),

                const SizedBox(
                  height: 6,
                ),

                Text(
                  item.description,
                  style:
                  TextStyle(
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
              'We collaborate with internationally recognized universities.',
            ),

            const SizedBox(
              height: 20,
            ),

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
                displayUniversities
                    .length,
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
                    const EdgeInsets
                        .all(14),
                    decoration:
                    BoxDecoration(
                      color: Colors.white
                          .withOpacity(
                        .96,
                      ),
                      borderRadius:
                      BorderRadius
                          .circular(
                        18,
                      ),
                      border:
                      Border.all(
                        color: neonBlue
                            .withOpacity(
                          .18,
                        ),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: neonBlue
                              .withOpacity(
                            .08,
                          ),
                          blurRadius: 20,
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
                          height: 8,
                        ),

                        Text(
                          university
                              .name,
                          textAlign:
                          TextAlign
                              .center,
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
                            fontSize:
                            10.5,
                            fontWeight:
                            FontWeight
                                .w700,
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
              eyebrow:
              'GET IN TOUCH',
              title:
              'Have questions about studying in the UK?',
              description:
              'Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway.',
            ),

            const SizedBox(
              height: 18,
            ),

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
                  BorderRadius
                      .circular(
                    30,
                  ),
                ),
              ),
              icon:
              const Icon(
                Icons
                    .chat_bubble_rounded,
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

            const SizedBox(
              height: 18,
            ),

            Wrap(
              spacing: 10,
              children: [
                _socialButton(
                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                  label:
                  'Instagram',
                  url:
                  'https://www.instagram.com/scholarshiphiveedutancy/',
                ),

                _socialButton(
                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                  label:
                  'WhatsApp',
                  url:
                  'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
                ),

                _socialButton(
                  image:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
                  label:
                  'Facebook',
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
      BorderRadius.circular(
        15,
      ),
      child: Tooltip(
        message: label,
        child: Container(
          width: 52,
          height: 52,
          padding:
          const EdgeInsets.all(6),
          decoration:
          BoxDecoration(
            color: Colors.white
                .withOpacity(.96),
            borderRadius:
            BorderRadius.circular(
              15,
            ),
            border: Border.all(
              color: neonBlue
                  .withOpacity(.2),
            ),
          ),
          child: _networkImage(
            image,
            fit: BoxFit.contain,
            radius:
            BorderRadius.circular(
              10,
            ),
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
              eyebrow:
              'OUR OFFICES',
              title:
              'Lahore · Islamabad · Minchinabad',
              description:
              'Three office locations.',
            ),

            const SizedBox(
              height: 18,
            ),

            ...offices.map(
                  (address) => Padding(
                padding:
                const EdgeInsets
                    .only(
                  bottom: 12,
                ),
                child: Container(
                  padding:
                  const EdgeInsets
                      .all(15),
                  decoration:
                  BoxDecoration(
                    color: _softSurface,
                    borderRadius:
                    BorderRadius
                        .circular(
                      16,
                    ),
                    border:
                    Border.all(
                      color: _borderColor,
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
                        color:
                        neonBlue,
                        size: 22,
                      ),

                      const SizedBox(
                        width: 10,
                      ),

                      Expanded(
                        child: Text(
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
                        width: 10,
                      ),

                      OutlinedButton(
                        onPressed:
                            () =>
                            _openMap(
                              address,
                            ),
                        style:
                        OutlinedButton.styleFrom(
                          foregroundColor:
                          neonBlue,
                          side:
                          BorderSide(
                            color: neonBlue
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
      decoration: BoxDecoration(
        color:
        _isDark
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
            shaderCallback: (bounds) =>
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
                fontWeight: FontWeight.w800,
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
            'Study in UK',
          ),

          appBar: AppBar(
            backgroundColor:
            currentAppBar,
            elevation: 0,

            title: Text(
              'Study in UK',
              style: TextStyle(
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
                ThemeController.toggleTheme,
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
                icon:
                const Icon(
                  Icons.call_rounded,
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
                  Icons.chat_rounded,
                  color:
                  neonPurple,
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

                child:
                Column(
                  children: [
                    _buildHero(),

                    _buildAdvantages(),

                    ...List.generate(
                      _processSections.length,
                          (index) =>
                          _buildProcessSection(
                            _processSections[
                            index],
                            index,
                          ),
                    ),

                    _buildUniversities(),

                    _buildContact(),

                    _buildOfficeMaps(),

                    _buildFooter(),

                    const SizedBox(
                      height: 92,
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
// ADVANTAGE MODEL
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

// =============================================================
// PROCESS SECTION MODEL
// =============================================================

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

// =============================================================
// PROCESS ITEM MODEL
// =============================================================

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

// =============================================================
// UNIVERSITY MODEL
// =============================================================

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
  State<_NeonBackground>
  createState() =>
      _NeonBackgroundState();
}

class _NeonBackgroundState
    extends State<_NeonBackground>
    with
        SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller =
    AnimationController(
      vsync: this,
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
    math.Random(41);

    final dotPaint =
    Paint()
      ..style =
          PaintingStyle.fill;

    final linePaint =
    Paint()
      ..style =
          PaintingStyle.stroke
      ..strokeWidth =
      .6;

    // ---------------------------------------------------------
    // STARS / DOTS
    // ---------------------------------------------------------

    for (
    int i = 0;
    i < 95;
    i++
    ) {
      final x =
          random.nextDouble() *
              size.width;

      final baseY =
          random.nextDouble() *
              size.height;

      final y =
          (baseY +
              progress * 28 +
              i * 1.7) %
              size.height;

      final radius =
          random.nextDouble() *
              1.5 +
              .25;

      dotPaint.color =
      i.isEven
          ? const Color(
        0xFF00E5FF,
      ).withOpacity(
        isDark ? .18 : .07,
      )
          : const Color(
        0xFF8B5CF6,
      ).withOpacity(
        isDark ? .14 : .06,
      );

      canvas.drawCircle(
        Offset(x, y),
        radius,
        dotPaint,
      );
    }

    // ---------------------------------------------------------
    // GRID
    // ---------------------------------------------------------

    const gridSpacing =
    55.0;

    linePaint.color =
        const Color(
          0xFF00E5FF,
        ).withOpacity(
          isDark ? .025 : .015,
        );

    for (
    double x = 0;
    x < size.width;
    x += gridSpacing
    ) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(
          x,
          size.height,
        ),
        linePaint,
      );
    }

    for (
    double y = 0;
    y < size.height;
    y += gridSpacing
    ) {
      canvas.drawLine(
        Offset(0, y),
        Offset(
          size.width,
          y,
        ),
        linePaint,
      );
    }

    // ---------------------------------------------------------
    // CYAN GLOW
    // ---------------------------------------------------------

    final glowPaint =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          const Color(
            0xFF00E5FF,
          ).withOpacity(
            isDark ? .10 : .035,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center:
          Offset(
            size.width * .18,
            size.height * .13,
          ),
          radius: 220,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .18,
        size.height * .13,
      ),
      220,
      glowPaint,
    );

    // ---------------------------------------------------------
    // PURPLE GLOW
    // ---------------------------------------------------------

    final glowPaint2 =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          const Color(
            0xFF8B5CF6,
          ).withOpacity(
            isDark ? .08 : .03,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center:
          Offset(
            size.width * .87,
            size.height * .73,
          ),
          radius: 250,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * .87,
        size.height * .73,
      ),
      250,
      glowPaint2,
    );
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter
      oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress ||
        oldDelegate.isDark !=
            isDark;
  }
}