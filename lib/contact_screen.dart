import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';
import 'home_screen.dart';
import 'about_us_screen.dart';
import 'study_visa_screen.dart';
import 'faq_screen.dart';
import 'privacy_policy_screen.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen>
    with SingleTickerProviderStateMixin {
  // =========================================================
  // COLORS
  // =========================================================

  static const Color darkBackground =
  Color(0xFF050816);

  static const Color cardBackground =
  Color(0xFF0D1326);

  static const Color neonBlue =
  Color(0xFF00E5FF);

  static const Color neonPurple =
  Color(0xFF8B5CF6);

  static const Color textWhite =
  Color(0xFFF7FBFF);

  static const Color mutedText =
  Color(0xFFB9C7DE);

  // =========================================================
  // THEME GETTERS
  // =========================================================

  bool get _isDark =>
      ThemeController.isDark;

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

  // =========================================================
  // CONTROLLERS
  // =========================================================

  final ScrollController _universityController =
  ScrollController();

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController _nameController =
  TextEditingController();

  final TextEditingController _emailController =
  TextEditingController();

  final TextEditingController _subjectController =
  TextEditingController();

  final TextEditingController _messageController =
  TextEditingController();

  Timer? _universityTimer;

  late final AnimationController _animationController;

  // =========================================================
  // HERO IMAGE
  // =========================================================

  static const String heroImage =
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-16-2026-11_50_15-PM.png';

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
      name: 'Massachusetts Institute of Technology',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/Massachusetts-Institute-of-Technology-MIT.png',
    ),
    _UniversityLogo(
      name: 'University of Oxford',
      image:
      'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/07/University-of-Oxford.png',
    ),
    _UniversityLogo(
      name: 'University of Cambridge',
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
  // OFFICE LOCATIONS
  // =========================================================

  final List<_OfficeLocation> _offices = const [
    _OfficeLocation(
      title: 'Lahore Office',
      address:
      '4, Block R, 3 Khayaban-e-Firdousi, Block R3, Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan',
      mapUrl:
      'https://www.google.com/maps/place/ScholarshipHive+Edutancy+%7C+Educational+Consultant+in+Lahore/@31.4504173,74.270691,17z/data=!3m1!4b1!4m6!3m5!1s0x8efdf7c0b6e4a4f3:0x17551d8618906fd8!8m2!3d31.4504173!4d74.270691!16s%2Fg%2F11y08g_g13?entry=ttu',
    ),
    _OfficeLocation(
      title: 'Islamabad Office',
      address:
      'P3CF+4CM Islamabad, Pakistan',
      mapUrl:
      'https://www.google.com/maps/search/?api=1&query=P3CF%2B4CM%20Islamabad%2C%20Pakistan',
    ),
    _OfficeLocation(
      title: 'Minchinabad Office',
      address:
      '5H68+WMC Minchinabad, Pakistan',
      mapUrl:
      'https://www.google.com/maps/search/?api=1&query=5H68%2BWMC%20Minchinabad%2C%20Pakistan',
    ),
  ];

  // =========================================================
  // INIT STATE
  // =========================================================

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    )..repeat();

    _universityTimer = Timer.periodic(
      const Duration(milliseconds: 35),
          (_) {
        if (!_universityController.hasClients) {
          return;
        }

        if (!_universityController.position.hasContentDimensions) {
          return;
        }

        final double max =
            _universityController.position.maxScrollExtent;

        if (max <= 0) {
          return;
        }

        final double next =
            _universityController.offset + 0.7;

        if (next >= max) {
          _universityController.jumpTo(0);
        } else {
          _universityController.jumpTo(next);
        }
      },
    );
  }

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _universityTimer?.cancel();
    _universityController.dispose();

    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();

    _animationController.dispose();

    super.dispose();
  }

  // =========================================================
  // OPEN URL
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
    await _launch(
      Uri.parse(
        'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
      ),
    );
  }

  // =========================================================
  // CALL AGENT
  // =========================================================

  Future<void> _callAgent() async {
    await _launch(
      Uri.parse(
        'tel:+923111101421',
      ),
    );
  }

  // =========================================================
  // OPEN MAP
  // =========================================================

  Future<void> _openMap(String url) async {
    await _launch(
      Uri.parse(url),
    );
  }

  // =========================================================
  // FORM SUBMIT
  // =========================================================

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final String name =
    _nameController.text.trim();

    final String email =
    _emailController.text.trim();

    final String subject =
    _subjectController.text.trim();

    final String message =
    _messageController.text.trim();

    final String whatsappMessage = '''
Hello ScholarshipHive Edutancy,

Name: $name
Email: $email
Subject: $subject

Message:
${message.isEmpty ? 'No message provided.' : message}
''';

    final String encodedMessage =
    Uri.encodeComponent(
      whatsappMessage,
    );

    final Uri appUrl = Uri.parse(
      'whatsapp://send?phone=923261980849&text=$encodedMessage',
    );

    final Uri webUrl = Uri.parse(
      'https://wa.me/923261980849?text=$encodedMessage',
    );

    try {
      final bool opened = await launchUrl(
        appUrl,
        mode: LaunchMode.externalApplication,
      );

      if (opened) {
        return;
      }
    } catch (_) {}

    try {
      await launchUrl(
        webUrl,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
  }

  // =========================================================
  // NETWORK IMAGE
  // =========================================================

  Widget _networkImage(
      String url, {
        double? height,
        double? width,
        BoxFit fit = BoxFit.cover,
        BorderRadius? radius,
      }) {
    final BorderRadius borderRadius =
        radius ?? BorderRadius.circular(20);

    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        url,
        width: width ?? double.infinity,
        height: height,
        fit: fit,
        errorBuilder:
            (context, error, stackTrace) {
          return Container(
            width: width ?? double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: _cardColor,
              borderRadius: borderRadius,
              border: Border.all(
                color: neonBlue.withOpacity(.25),
              ),
            ),
            child: const Icon(
              Icons.image_not_supported_outlined,
              color: neonBlue,
              size: 42,
            ),
          );
        },
        loadingBuilder:
            (context, child, progress) {
          if (progress == null) {
            return child;
          }

          return Container(
            width: width ?? double.infinity,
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
    bool center = false,
  }) {
    return Column(
      crossAxisAlignment:
      center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
          center
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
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
            textAlign:
            center
                ? TextAlign.center
                : TextAlign.start,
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
            textAlign:
            center
                ? TextAlign.center
                : TextAlign.start,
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
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        32,
      ),
      child: LayoutBuilder(
        builder:
            (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 820;

          final Widget content =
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
                      BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color:
                          neonBlue.withOpacity(.55),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'GET IN TOUCH',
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
                  'Contact\nScholarshipHive',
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
                'Contact ScholarshipHive Edutancy for professional guidance on scholarships, study abroad opportunities, university admissions, student visas, and international education. Our experienced consultants are available to answer your questions and help you choose the right study destination and application pathway.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 15,
                  height: 1.7,
                ),
              ),

              const SizedBox(height: 20),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton.icon(
                    onPressed: _contactUs,
                    icon: const Icon(
                      Icons.chat_rounded,
                      size: 18,
                    ),
                    label: const Text(
                      'Contact Us Now',
                    ),
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      neonBlue,
                      foregroundColor:
                      darkBackground,
                      elevation: 0,
                      padding:
                      const EdgeInsets.symmetric(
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
                  ),
                  OutlinedButton.icon(
                    onPressed: _callAgent,
                    icon: const Icon(
                      Icons.call_rounded,
                      size: 18,
                    ),
                    label: const Text(
                      'Call Agent',
                    ),
                    style:
                    OutlinedButton.styleFrom(
                      foregroundColor:
                      neonPurple,
                      side: BorderSide(
                        color:
                        neonPurple.withOpacity(
                          .5,
                        ),
                      ),
                      padding:
                      const EdgeInsets.symmetric(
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
                  ),
                ],
              ),

              const SizedBox(height: 26),

              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.only(
                  top: 20,
                ),
                decoration:
                BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: _borderColor,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Three office locations',
                      style: TextStyle(
                        color: _primaryText,
                        fontSize: 15,
                        fontWeight:
                        FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'Lahore · Islamabad · Minchinabad',
                      style: TextStyle(
                        color: _secondaryText,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );

          final Widget image =
          Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight:
              wide ? 470 : 420,
            ),
            decoration:
            BoxDecoration(
              borderRadius:
              BorderRadius.circular(28),
              color: _cardColor,
              border: Border.all(
                color:
                neonBlue.withOpacity(.15),
              ),
              boxShadow: [
                BoxShadow(
                  color:
                  neonBlue.withOpacity(
                    _isDark ? .09 : .05,
                  ),
                  blurRadius: 35,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: _networkImage(
              heroImage,
              height:
              wide ? 470 : 420,
              fit: BoxFit.contain,
              radius:
              BorderRadius.circular(28),
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 11,
                  child: content,
                ),
                const SizedBox(width: 35),
                Expanded(
                  flex: 9,
                  child: image,
                ),
              ],
            );
          }

          return Column(
            children: [
              content,
              const SizedBox(height: 30),
              image,
            ],
          );
        },
      ),
    );
  }

  // =========================================================
  // CONTACT FORM
  // =========================================================

  Widget _buildContactForm() {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      child: _card(
        padding:
        const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _sectionHeader(
                eyebrow:
                'SEND A MESSAGE',
                title:
                'Let’s talk about your study journey',
                description:
                'Fill in your details and send your enquiry directly to ScholarshipHive Edutancy.',
              ),

              const SizedBox(height: 24),

              _buildField(
                controller:
                _nameController,
                label: 'Your name',
                icon:
                Icons.person_outline_rounded,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              _buildField(
                controller:
                _emailController,
                label: 'Your email',
                icon:
                Icons.email_outlined,
                keyboardType:
                TextInputType.emailAddress,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Please enter your email';
                  }

                  final RegExp emailRegex =
                  RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  );

                  if (!emailRegex.hasMatch(
                    value.trim(),
                  )) {
                    return 'Please enter a valid email';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              _buildField(
                controller:
                _subjectController,
                label: 'Subject',
                icon:
                Icons.subject_rounded,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Please enter a subject';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              _buildField(
                controller:
                _messageController,
                label:
                'Your message (optional)',
                icon:
                Icons.message_outlined,
                maxLines: 6,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child:
                ElevatedButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(
                    Icons.send_rounded,
                  ),
                  label: const Text(
                    'Submit',
                    style: TextStyle(
                      fontWeight:
                      FontWeight.w800,
                    ),
                  ),
                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    neonBlue,
                    foregroundColor:
                    darkBackground,
                    elevation: 0,
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 15,
                    ),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // INPUT FIELD
  // =========================================================

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      maxLines: maxLines,
      style: TextStyle(
        color: _primaryText,
        fontSize: 14,
      ),
      cursorColor: neonBlue,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: _secondaryText,
          fontSize: 13,
        ),
        prefixIcon: Icon(
          icon,
          color: neonBlue,
          size: 21,
        ),
        filled: true,
        fillColor: _softSurface,
        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        enabledBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(16),
          borderSide:
          BorderSide(
            color: _borderColor,
          ),
        ),
        focusedBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(16),
          borderSide:
          const BorderSide(
            color: neonBlue,
            width: 1.2,
          ),
        ),
        errorBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(16),
          borderSide:
          const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        focusedErrorBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(16),
          borderSide:
          const BorderSide(
            color: Colors.redAccent,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // PARTNER UNIVERSITIES
  // =========================================================

  Widget _buildUniversities() {
    final List<_UniversityLogo> sliderItems = [
      ..._universities,
      ..._universities,
    ];

    return Padding(
      padding:
      const EdgeInsets.only(
        top: 35,
        bottom: 5,
      ),
      child: Column(
        children: [
          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 18,
            ),
            child: _sectionHeader(
              eyebrow:
              'OUR PARTNER UNIVERSITIES',
              title:
              'We collaborate with internationally recognized universities',
              center: true,
            ),
          ),

          const SizedBox(height: 22),

          SizedBox(
            height: 90,
            child:
            ListView.builder(
              controller:
              _universityController,
              physics:
              const NeverScrollableScrollPhysics(),
              scrollDirection:
              Axis.horizontal,
              itemCount:
              sliderItems.length,
              itemBuilder:
                  (context, index) {
                final _UniversityLogo item =
                sliderItems[index];

                return Container(
                  width: 150,
                  margin:
                  const EdgeInsets.symmetric(
                    horizontal: 14,
                  ),
                  padding:
                  const EdgeInsets.all(12),
                  decoration:
                  BoxDecoration(
                    color: _cardColor,
                    borderRadius:
                    BorderRadius.circular(
                      18,
                    ),
                    border:
                    Border.all(
                      color:
                      _borderColor,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color:
                        neonBlue.withOpacity(
                          _isDark
                              ? .05
                              : .035,
                        ),
                        blurRadius: 18,
                      ),
                    ],
                  ),
                  child: _networkImage(
                    item.image,
                    fit: BoxFit.contain,
                    radius:
                    BorderRadius.circular(
                      12,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // OFFICES
  // =========================================================

  Widget _buildOffices() {
    return Padding(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        35,
        18,
        20,
      ),
      child: _card(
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
              'Visit one of our three office locations or open the location directly in Google Maps.',
            ),

            const SizedBox(height: 20),

            LayoutBuilder(
              builder:
                  (context, constraints) {
                final bool wide =
                    constraints.maxWidth >=
                        850;

                if (wide) {
                  return Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children:
                    _offices.map(
                          (office) {
                        return Expanded(
                          child: Padding(
                            padding:
                            const EdgeInsets
                                .only(
                              right: 10,
                            ),
                            child:
                            _officeCard(
                              office,
                            ),
                          ),
                        );
                      },
                    ).toList(),
                  );
                }

                return Column(
                  children:
                  _offices.map(
                        (office) {
                      return Padding(
                        padding:
                        const EdgeInsets
                            .only(
                          bottom: 14,
                        ),
                        child:
                        _officeCard(
                          office,
                        ),
                      );
                    },
                  ).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // OFFICE CARD
  // =========================================================

  Widget _officeCard(
      _OfficeLocation office,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: _softSurface,
        borderRadius:
        BorderRadius.circular(18),
        border: Border.all(
          color: _borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration:
                BoxDecoration(
                  color:
                  neonBlue.withOpacity(.10),
                  shape: BoxShape.circle,
                  border:
                  Border.all(
                    color:
                    neonBlue.withOpacity(.25),
                  ),
                ),
                child:
                const Icon(
                  Icons.location_on_rounded,
                  color: neonBlue,
                  size: 21,
                ),
              ),

              const SizedBox(width: 11),

              Expanded(
                child: Text(
                  office.title,
                  style: TextStyle(
                    color: _primaryText,
                    fontSize: 15,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          Text(
            office.address,
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13,
              height: 1.55,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child:
            OutlinedButton.icon(
              onPressed: () =>
                  _openMap(
                    office.mapUrl,
                  ),
              icon: const Icon(
                Icons.map_rounded,
                size: 18,
              ),
              label: const Text(
                'Maps ↗',
              ),
              style:
              OutlinedButton.styleFrom(
                foregroundColor:
                neonBlue,
                side: BorderSide(
                  color:
                  neonBlue.withOpacity(
                    .38,
                  ),
                ),
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    14,
                  ),
                ),
                padding:
                const EdgeInsets.symmetric(
                  vertical: 12,
                ),
              ),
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
    return Container(
      width: double.infinity,
      margin:
      const EdgeInsets.only(
        top: 30,
      ),
      padding:
      const EdgeInsets.fromLTRB(
        20,
        36,
        20,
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
                fontSize: 31,
                height: 1.05,
                fontWeight:
                FontWeight.w800,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            'Have questions about studying abroad? Contact ScholarshipHive Edutancy, trusted Study Abroad Consultants in Pakistan, today. Our experienced consultants are ready to help you choose the right university, scholarship, and visa pathway. Contact us today to start your journey.',
            style: TextStyle(
              color: _secondaryText,
              fontSize: 13,
              height: 1.65,
            ),
          ),

          const SizedBox(height: 28),

          Text(
            'Explore Link',
            style: TextStyle(
              color: _primaryText,
              fontSize: 21,
              fontWeight:
              FontWeight.w800,
            ),
          ),

          const SizedBox(height: 14),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              // HOME → INTERNAL APP PAGE
              _footerLink(
                title: 'Home',
                onTap: () => _openInternalPage(
                  const HomeScreen(),
                ),
              ),

              // ABOUT US → INTERNAL APP PAGE
              _footerLink(
                title: 'About Us',
                onTap: () => _openInternalPage(
                  const AboutUsScreen(),
                ),
              ),

              // STUDY VISA → INTERNAL APP PAGE
              _footerLink(
                title: 'Study Visa',
                onTap: () => _openInternalPage(
                  const StudyVisaScreen(),
                ),
              ),

              // FAQs → INTERNAL APP PAGE
              _footerLink(
                title: 'FAQs',
                onTap: () => _openInternalPage(
                  const FAQScreen(),
                ),
              ),

              // TESTIMONIALS
              // Separate TestimonialsScreen abhi available nahi hai,
              // is liye existing HomeScreen ke andar internal open.
              _footerLink(
                title: 'Testimonials',
                onTap: () => _openInternalPage(
                  const HomeScreen(),
                ),
              ),

              // CONTACT
              // User already Contact screen par hai,
              // is liye duplicate page push nahi hoga.
              _footerLink(
                title: 'Contact',
                onTap: () {},
              ),

              // PRIVACY POLICY → INTERNAL APP PAGE
              _footerLink(
                title: 'Privacy Policy',
                onTap: () => _openInternalPage(
                  const PrivacyPolicyScreen(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          InkWell(
            onTap: _callAgent,
            borderRadius:
            BorderRadius.circular(10),
            child: const Text(
              '+92 3111101421',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                decoration:
                TextDecoration.underline,
                decorationColor:
                neonBlue,
              ),
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                url:
                'https://www.instagram.com/scholarshiphiveedutancy/',
              ),
              const SizedBox(width: 14),
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                url:
                'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K',
              ),
              const SizedBox(width: 14),
              _socialButton(
                image:
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
                url:
                'https://www.facebook.com/AbdulWahabTBO/',
              ),
            ],
          ),

          const SizedBox(height: 30),

          Container(
            width: double.infinity,
            height: 1,
            color: _borderColor,
          ),

          const SizedBox(height: 18),

          Center(
            child: Text(
              '© 2026 ScholarshipHive Edutancy. All Rights Reserved.\nDesigned for Future Global Leaders.',
              textAlign:
              TextAlign.center,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 12,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // INTERNAL PAGE NAVIGATION
  // =========================================================

  void _openInternalPage(Widget page) {
    if (!mounted) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => page,
      ),
    );
  }

  // =========================================================
  // FOOTER LINK
  // =========================================================

  Widget _footerLink({
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
      BorderRadius.circular(20),
      child: Container(
        padding:
        const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 9,
        ),
        decoration:
        BoxDecoration(
          color: _softSurface,
          borderRadius:
          BorderRadius.circular(20),
          border: Border.all(
            color: _borderColor,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: _secondaryText,
            fontSize: 12,
            fontWeight:
            FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // SOCIAL BUTTON
  // =========================================================

  Widget _socialButton({
    required String image,
    required String url,
  }) {
    return InkWell(
      onTap: () =>
          _launch(Uri.parse(url)),
      borderRadius:
      BorderRadius.circular(14),
      child: Container(
        width: 48,
        height: 48,
        padding:
        const EdgeInsets.all(5),
        decoration:
        BoxDecoration(
          color: _softSurface,
          borderRadius:
          BorderRadius.circular(14),
          border: Border.all(
            color: _borderColor,
          ),
        ),
        child:
        _networkImage(
          image,
          fit: BoxFit.contain,
          radius:
          BorderRadius.circular(10),
        ),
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

        final Color currentBackground =
        isDark
            ? darkBackground
            : const Color(
          0xFFF4F9FF,
        );

        final Color currentAppBar =
        isDark
            ? darkBackground
            : const Color(
          0xFFF4F9FF,
        );

        final Color currentTitleColor =
        isDark
            ? textWhite
            : const Color(
          0xFF12335A,
        );

        final Color fabForeground =
        isDark
            ? darkBackground
            : Colors.white;

        return Scaffold(
          backgroundColor:
          currentBackground,

          drawer:
          const AppDrawer(
            currentPage:
            'Contact',
          ),

          appBar:
          AppBar(
            backgroundColor:
            currentAppBar,
            elevation:
            0,
            title:
            Text(
              'Contact ScholarshipHive',
              style:
              TextStyle(
                color:
                currentTitleColor,
                fontWeight:
                FontWeight.w800,
                fontSize:
                18,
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
            fabForeground,
            icon:
            const Icon(
              Icons.call_rounded,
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
          Stack(
            children: [
              Positioned.fill(
                child:
                AnimatedBuilder(
                  animation:
                  _animationController,
                  builder:
                      (
                      context,
                      child,
                      ) {
                    return _NeonBackground(
                      isDark:
                      isDark,
                      progress:
                      _animationController
                          .value,
                    );
                  },
                ),
              ),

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

                      _buildContactForm(),

                      _buildUniversities(),

                      _buildOffices(),

                      _buildFooter(),

                      const SizedBox(
                        height:
                        85,
                      ),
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
}

// =========================================================
// UNIVERSITY MODEL
// =========================================================

class _UniversityLogo {
  final String name;
  final String image;

  const _UniversityLogo({
    required this.name,
    required this.image,
  });
}

// =========================================================
// OFFICE MODEL
// =========================================================

class _OfficeLocation {
  final String title;
  final String address;
  final String mapUrl;

  const _OfficeLocation({
    required this.title,
    required this.address,
    required this.mapUrl,
  });
}

// =========================================================
// NEON BACKGROUND WIDGET
// =========================================================

class _NeonBackground extends StatelessWidget {
  final bool isDark;
  final double progress;

  const _NeonBackground({
    required this.isDark,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _NeonPainter(
        isDark: isDark,
        progress: progress,
      ),
      child: const SizedBox.expand(),
    );
  }
}

// =========================================================
// NEON PAINTER
// =========================================================

class _NeonPainter
    extends CustomPainter {
  final bool isDark;
  final double progress;

  static const Color neonBlue =
  Color(0xFF00E5FF);

  static const Color neonPurple =
  Color(0xFF8B5CF6);

  _NeonPainter({
    required this.isDark,
    required this.progress,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    if (size.width <= 0 ||
        size.height <= 0) {
      return;
    }

    final Paint dotPaint =
    Paint();

    final Paint linePaint =
    Paint();

    // =======================================================
    // PARTICLES
    // =======================================================

    final math.Random random =
    math.Random(17);

    for (
    int i = 0;
    i < 110;
    i++
    ) {
      final double x =
          random.nextDouble() *
              size.width;

      final double baseY =
          random.nextDouble() *
              size.height;

      final double y =
          (baseY +
              progress *
                  28 +
              i *
                  1.7) %
              size.height;

      final double radius =
          random.nextDouble() *
              1.5 +
              .25;

      dotPaint.color =
      i.isEven
          ? neonBlue.withOpacity(
        isDark
            ? .18
            : .07,
      )
          : neonPurple.withOpacity(
        isDark
            ? .14
            : .06,
      );

      canvas.drawCircle(
        Offset(
          x,
          y,
        ),
        radius,
        dotPaint,
      );
    }

    // =======================================================
    // GRID
    // =======================================================

    const double gridSpacing =
    55.0;

    linePaint.color =
        neonBlue.withOpacity(
          isDark
              ? .025
              : .015,
        );

    for (
    double x = 0;
    x < size.width;
    x += gridSpacing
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
        linePaint,
      );
    }

    for (
    double y = 0;
    y < size.height;
    y += gridSpacing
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
        linePaint,
      );
    }

    // =======================================================
    // CYAN GLOW
    // =======================================================

    final Paint glowPaint =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          neonBlue.withOpacity(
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
            size.width *
                .18,
            size.height *
                .13,
          ),
          radius:
          220,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width *
            .18,
        size.height *
            .13,
      ),
      220,
      glowPaint,
    );

    // =======================================================
    // PURPLE GLOW
    // =======================================================

    final Paint glowPaint2 =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          neonPurple.withOpacity(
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
            size.width *
                .87,
            size.height *
                .73,
          ),
          radius:
          250,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width *
            .87,
        size.height *
            .73,
      ),
      250,
      glowPaint2,
    );
  }

  @override
  bool shouldRepaint(
      covariant _NeonPainter oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress ||
        oldDelegate.isDark !=
            isDark;
  }
}