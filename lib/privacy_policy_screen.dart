import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_drawer.dart';
import 'theme_controller.dart';

const Color _neonBlue = Color(0xFF00E5FF);
const Color _neonPurple = Color(0xFF8B5CF6);
const Color _neonRed = Color(0xFFFF375F);
const Color _neonGreen = Color(0xFF22C55E);

const Color _darkBackground = Color(0xFF050816);
const Color _darkCard = Color(0xFF0D1326);
const Color _darkSecondary = Color(0xFFB9C7DE);
const Color _darkWhite = Color(0xFFF7FBFF);

const Color _lightBackground = Color(0xFFF4F8FC);
const Color _lightCard = Color(0xFFFFFFFF);
const Color _lightSecondary = Color(0xFF5D6B82);
const Color _lightText = Color(0xFF12213A);

const String _privacyHeroImage =
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png';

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

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() =>
      _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState
    extends State<PrivacyPolicyScreen> {
  final GlobalKey _policyKey = GlobalKey();

  bool get _isDark =>
      ThemeController.themeMode.value ==
          ThemeMode.dark;

  Color get _background =>
      _isDark
          ? _darkBackground
          : _lightBackground;

  Color get _cardColor =>
      _isDark ? _darkCard : _lightCard;

  Color get _primaryText =>
      _isDark ? _darkWhite : _lightText;

  Color get _secondaryText =>
      _isDark
          ? _darkSecondary
          : _lightSecondary;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable:
      ThemeController.themeMode,
      builder: (context, mode, _) {
        final bool isDark =
            mode == ThemeMode.dark;

        return Scaffold(
          backgroundColor: isDark
              ? _darkBackground
              : _lightBackground,

          drawer: const AppDrawer(
            currentPage: 'Privacy Policy',
          ),

          appBar: AppBar(
            backgroundColor: isDark
                ? _darkBackground
                : _lightBackground,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: false,

            iconTheme: IconThemeData(
              color: isDark
                  ? _darkWhite
                  : _lightText,
            ),

            title: Text(
              'Privacy Policy',
              style: TextStyle(
                color: isDark
                    ? _darkWhite
                    : _lightText,
                fontSize: 20,
                fontWeight:
                FontWeight.w900,
              ),
            ),

            actions: [
              IconButton(
                onPressed:
                ThemeController
                    .toggleTheme,
                tooltip: isDark
                    ? 'Switch to light mode'
                    : 'Switch to dark mode',
                icon: AnimatedSwitcher(
                  duration:
                  const Duration(
                    milliseconds: 300,
                  ),
                  child: Icon(
                    isDark
                        ? Icons
                        .light_mode_rounded
                        : Icons
                        .dark_mode_rounded,
                    key:
                    ValueKey(isDark),
                    color: isDark
                        ? _neonBlue
                        : _neonPurple,
                  ),
                ),
              ),
              const SizedBox(width: 6),
            ],
          ),

          body: Stack(
            children: [
              const Positioned.fill(
                child:
                _PrivacyNeonBackground(),
              ),

              Positioned.fill(
                child: Container(
                  color:
                  _background.withOpacity(
                    isDark ? 0.82 : 0.94,
                  ),
                ),
              ),

              SafeArea(
                child:
                SingleChildScrollView(
                  physics:
                  const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      _buildHero(),
                      _buildPrivacySections(),
                      _buildConsent(),
                      _buildContactCta(),
                      _buildContact(),
                      _buildOffices(),
                      _buildFooter(),
                      const SizedBox(
                        height: 110,
                      ),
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
            icon: const Icon(
              Icons.chat_rounded,
            ),
            label: const Text(
              'WhatsApp',
              style: TextStyle(
                fontWeight:
                FontWeight.w900,
              ),
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // SHELL
  // =========================================================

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
          const BoxConstraints(
            maxWidth: 1225,
          ),
          child: child,
        ),
      ),
    );
  }

  // =========================================================
  // HERO
  // =========================================================

  Widget _buildHero() {
    return _sectionShell(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        24,
        18,
        38,
      ),
      child: LayoutBuilder(
        builder: (
            context,
            constraints,
            ) {
          final bool wide =
              constraints.maxWidth >= 850;

          final Widget content =
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _topLabel(
                icon:
                Icons.privacy_tip_rounded,
                text:
                'LEGAL · DATA PROTECTION',
                accent: _neonBlue,
              ),

              const SizedBox(
                height: 20,
              ),

              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Privacy ',
                      style: TextStyle(
                        color: _primaryText,
                        fontSize:
                        wide ? 58 : 43,
                        height: 0.98,
                        fontWeight:
                        FontWeight.w900,
                        letterSpacing:
                        -1.8,
                      ),
                    ),
                    TextSpan(
                      text: 'Policy',
                      style: TextStyle(
                        color: _neonRed,
                        fontSize:
                        wide ? 58 : 43,
                        height: 0.98,
                        fontWeight:
                        FontWeight.w900,
                        letterSpacing:
                        -1.8,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              Text(
                'This Privacy Policy explains how '
                    'ScholarshipHive Edutancy collects, '
                    'uses, protects, and manages your '
                    'personal information when you visit '
                    'our website or use our educational '
                    'consultancy services.',
                style: TextStyle(
                  color:
                  _secondaryText,
                  fontSize: 16,
                  height: 1.7,
                ),
              ),

              const SizedBox(
                height: 18,
              ),

              Container(
                padding:
                const EdgeInsets.only(
                  left: 16,
                ),
                decoration:
                BoxDecoration(
                  border: Border(
                    left: BorderSide(
                      color: _neonRed,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  'By accessing or using our website, '
                      'you agree to this Privacy Policy.',
                  style: TextStyle(
                    color:
                    _secondaryText,
                    fontSize: 14.5,
                    height: 1.6,
                    fontWeight:
                    FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _infoBadge(
                    icon:
                    Icons.update_rounded,
                    title: 'Last Updated',
                    value:
                    'August 21, 2026',
                    accent:
                    _neonBlue,
                  ),
                  _infoBadge(
                    icon:
                    Icons.people_alt_rounded,
                    title: 'Applies To',
                    value:
                    'Website visitors & service clients',
                    accent:
                    _neonPurple,
                  ),
                  _infoBadge(
                    icon:
                    Icons.shield_rounded,
                    title: 'Data Promise',
                    value:
                    'We never sell your personal information.',
                    accent:
                    _neonRed,
                  ),
                ],
              ),
            ],
          );

          final Widget image =
          _heroImageCard();

          if (wide) {
            return Row(
              crossAxisAlignment:
              CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 11,
                  child: content,
                ),
                const SizedBox(
                  width: 38,
                ),
                Expanded(
                  flex: 7,
                  child: image,
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              content,
              const SizedBox(
                height: 30,
              ),
              image,
            ],
          );
        },
      ),
    );
  }

  Widget _heroImageCard() {
    return Container(
      decoration:
      BoxDecoration(
        borderRadius:
        BorderRadius.circular(30),
        border: Border.all(
          color:
          _neonBlue.withOpacity(0.20),
        ),
        boxShadow: [
          BoxShadow(
            color:
            _neonBlue.withOpacity(
              _isDark ? 0.10 : 0.055,
            ),
            blurRadius: 35,
            spreadRadius: 2,
            offset:
            const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(30),
        child: AspectRatio(
          aspectRatio: 1.05,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                _privacyHeroImage,
                fit: BoxFit.cover,
                loadingBuilder: (
                    context,
                    child,
                    progress,
                    ) {
                  if (progress == null) {
                    return child;
                  }

                  return Container(
                    color:
                    _cardColor,
                    alignment:
                    Alignment.center,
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
                    color:
                    _cardColor,
                    alignment:
                    Alignment.center,
                    child: Icon(
                      Icons
                          .privacy_tip_rounded,
                      size: 78,
                      color:
                      _neonBlue,
                    ),
                  );
                },
              ),

              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Container(
                  padding:
                  const EdgeInsets.all(
                    15,
                  ),
                  decoration:
                  BoxDecoration(
                    color:
                    Colors.black.withOpacity(
                      0.60,
                    ),
                    borderRadius:
                    BorderRadius.circular(
                      17,
                    ),
                    border: Border.all(
                      color:
                      _neonBlue.withOpacity(
                        0.28,
                      ),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons
                            .verified_user_rounded,
                        color:
                        _neonBlue,
                        size: 21,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [
                            Text(
                              'Your Privacy Matters',
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight
                                    .w900,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(
                              height: 3,
                            ),
                            Text(
                              'ScholarshipHive Edutancy',
                              style:
                              TextStyle(
                                color:
                                _neonBlue,
                                fontSize: 11,
                                fontWeight:
                                FontWeight
                                    .w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
  // PRIVACY SECTIONS
  // =========================================================

  Widget _buildPrivacySections() {
    return Container(
      key: _policyKey,
      child: _sectionShell(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeading(
              eyebrow: 'PRIVACY POLICY',
              title:
              'How your information is handled',
              description:
              'Please review the following sections '
                  'to understand what information we collect, '
                  'how it is used, how it is protected, '
                  'and what privacy rights may apply.',
            ),

            const SizedBox(
              height: 25,
            ),

            ..._privacySections
                .map(
                  (section) =>
                  Padding(
                    padding:
                    const EdgeInsets.only(
                      bottom: 15,
                    ),
                    child:
                    _privacySectionCard(
                      section,
                    ),
                  ),
            )
                .toList(),
          ],
        ),
      ),
    );
  }

  Widget _privacySectionCard(
      _PrivacySection section,
      ) {
    return Container(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        20,
      ),
      decoration:
      BoxDecoration(
        color:
        _cardColor.withOpacity(
          _isDark ? 0.94 : 0.98,
        ),
        borderRadius:
        BorderRadius.circular(22),
        border: Border.all(
          color:
          section.accent.withOpacity(
            _isDark ? 0.15 : 0.11,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color:
            section.accent.withOpacity(
              _isDark ? 0.035 : 0.018,
            ),
            blurRadius: 22,
            offset:
            const Offset(0, 9),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                alignment:
                Alignment.center,
                decoration:
                BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(
                    14,
                  ),
                  gradient:
                  LinearGradient(
                    colors: [
                      section.accent
                          .withOpacity(
                        0.15,
                      ),
                      _neonPurple
                          .withOpacity(
                        0.07,
                      ),
                    ],
                  ),
                  border:
                  Border.all(
                    color: section
                        .accent
                        .withOpacity(
                      0.18,
                    ),
                  ),
                ),
                child: Text(
                  section.number,
                  style:
                  TextStyle(
                    color:
                    section.accent,
                    fontSize: 13,
                    fontWeight:
                    FontWeight
                        .w900,
                  ),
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
                    Text(
                      section.title,
                      style:
                      TextStyle(
                        color:
                        _primaryText,
                        fontSize: 19,
                        height: 1.2,
                        fontWeight:
                        FontWeight
                            .w900,
                      ),
                    ),

                    const SizedBox(
                      height: 4,
                    ),

                    Container(
                      width: 35,
                      height: 2,
                      decoration:
                      BoxDecoration(
                        color:
                        section.accent,
                        borderRadius:
                        BorderRadius
                            .circular(
                          50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          if (section.paragraphs
              .isNotEmpty) ...[
            const SizedBox(
              height: 17,
            ),
            ...section.paragraphs
                .map(
                  (text) => Padding(
                padding:
                const EdgeInsets
                    .only(
                  bottom: 9,
                ),
                child: Text(
                  text,
                  style:
                  TextStyle(
                    color:
                    _secondaryText,
                    fontSize: 14,
                    height: 1.65,
                  ),
                ),
              ),
            )
                .toList(),
          ],

          if (section.subsections
              .isNotEmpty) ...[
            const SizedBox(
              height: 6,
            ),
            ...section.subsections
                .map(
                  (sub) =>
                  _subSection(
                    sub,
                    section.accent,
                  ),
            )
                .toList(),
          ],

          if (section.bullets
              .isNotEmpty) ...[
            const SizedBox(
              height: 4,
            ),
            ...section.bullets
                .map(
                  (bullet) =>
                  _bulletItem(
                    bullet,
                    section.accent,
                  ),
            )
                .toList(),
          ],

          if (section.notice != null) ...[
            const SizedBox(
              height: 8,
            ),
            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(
                14,
              ),
              decoration:
              BoxDecoration(
                color:
                section.accent
                    .withOpacity(
                  0.07,
                ),
                borderRadius:
                BorderRadius.circular(
                  14,
                ),
                border:
                Border.all(
                  color:
                  section.accent
                      .withOpacity(
                    0.16,
                  ),
                ),
              ),
              child: Row(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Icon(
                    Icons
                        .verified_rounded,
                    color:
                    section.accent,
                    size: 19,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Text(
                      section.notice!,
                      style:
                      TextStyle(
                        color:
                        _primaryText,
                        fontSize: 13,
                        height: 1.55,
                        fontWeight:
                        FontWeight
                            .w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _subSection(
      _PrivacySubSection sub,
      Color accent,
      ) {
    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 14,
      ),
      padding:
      const EdgeInsets.all(14),
      decoration:
      BoxDecoration(
        color: accent.withOpacity(
          _isDark ? 0.035 : 0.025,
        ),
        borderRadius:
        BorderRadius.circular(15),
        border: Border.all(
          color:
          accent.withOpacity(0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            sub.title,
            style: TextStyle(
              color: _primaryText,
              fontSize: 14.5,
              fontWeight:
              FontWeight.w900,
            ),
          ),

          if (sub.description != null) ...[
            const SizedBox(
              height: 7,
            ),
            Text(
              sub.description!,
              style: TextStyle(
                color: _secondaryText,
                fontSize: 13.5,
                height: 1.55,
              ),
            ),
          ],

          const SizedBox(
            height: 7,
          ),

          ...sub.bullets.map(
                (item) => _bulletItem(
              item,
              accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _bulletItem(
      String text,
      Color accent,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 8,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 7,
            height: 7,
            margin:
            const EdgeInsets.only(
              top: 7,
              right: 10,
            ),
            decoration:
            BoxDecoration(
              shape: BoxShape.circle,
              color: accent,
              boxShadow: [
                BoxShadow(
                  color:
                  accent.withOpacity(
                    0.35,
                  ),
                  blurRadius: 7,
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color:
                _secondaryText,
                fontSize: 13.5,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CONSENT
  // =========================================================

  Widget _buildConsent() {
    return _sectionShell(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        16,
        18,
        35,
      ),
      child: Container(
        width: double.infinity,
        padding:
        const EdgeInsets.all(24),
        decoration:
        BoxDecoration(
          borderRadius:
          BorderRadius.circular(26),
          gradient: LinearGradient(
            colors: [
              _neonBlue.withOpacity(
                _isDark ? 0.12 : 0.065,
              ),
              _neonPurple.withOpacity(
                _isDark ? 0.10 : 0.055,
              ),
            ],
            begin:
            Alignment.topLeft,
            end:
            Alignment.bottomRight,
          ),
          border: Border.all(
            color:
            _neonBlue.withOpacity(
              0.18,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Container(
              width: 54,
              height: 54,
              alignment:
              Alignment.center,
              decoration:
              BoxDecoration(
                shape: BoxShape.circle,
                color:
                _neonGreen.withOpacity(
                  0.10,
                ),
                border:
                Border.all(
                  color:
                  _neonGreen.withOpacity(
                    0.22,
                  ),
                ),
              ),
              child: const Icon(
                Icons
                    .check_rounded,
                color: _neonGreen,
                size: 28,
              ),
            ),

            const SizedBox(
              width: 15,
            ),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    'Consent',
                    style:
                    TextStyle(
                      color:
                      _primaryText,
                      fontSize: 21,
                      fontWeight:
                      FontWeight.w900,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Text(
                    'By using ScholarshipHive Edutancy, '
                        'you acknowledge that you have read, '
                        'understood, and agreed to this '
                        'Privacy Policy.',
                    style:
                    TextStyle(
                      color:
                      _secondaryText,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(
                    height: 11,
                  ),

                  Row(
                    children: [
                      const Icon(
                        Icons
                            .update_rounded,
                        color:
                        _neonBlue,
                        size: 16,
                      ),
                      const SizedBox(
                        width: 6,
                      ),
                      Text(
                        'Last Updated: ',
                        style:
                        TextStyle(
                          color:
                          _secondaryText,
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        'August 21, 2026',
                        style:
                        TextStyle(
                          color:
                          _neonBlue,
                          fontSize: 12,
                          fontWeight:
                          FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // CONTACT CTA
  // =========================================================

  Widget _buildContactCta() {
    return _sectionShell(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        10,
        18,
        34,
      ),
      child: Container(
        width: double.infinity,
        padding:
        const EdgeInsets.all(28),
        decoration:
        BoxDecoration(
          borderRadius:
          BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [
              _neonRed.withOpacity(
                _isDark ? 0.11 : 0.065,
              ),
              _neonPurple.withOpacity(
                _isDark ? 0.13 : 0.065,
              ),
              _neonBlue.withOpacity(
                _isDark ? 0.09 : 0.045,
              ),
            ],
            begin:
            Alignment.topLeft,
            end:
            Alignment.bottomRight,
          ),
          border: Border.all(
            color:
            _neonPurple.withOpacity(
              0.18,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color:
              _neonPurple.withOpacity(
                0.07,
              ),
              blurRadius: 28,
              spreadRadius: 2,
            ),
          ],
        ),
        child: LayoutBuilder(
          builder:
              (
              context,
              constraints,
              ) {
            final bool wide =
                constraints.maxWidth >=
                    760;

            final Widget copy =
            Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  'Questions about your privacy?',
                  style:
                  TextStyle(
                    color:
                    _primaryText,
                    fontSize:
                    wide ? 31 : 26,
                    fontWeight:
                    FontWeight.w900,
                    height: 1.15,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Text(
                  'Reach out to ScholarshipHive Edutancy — '
                      'we’re happy to explain how your information '
                      'is collected, used, and protected.',
                  style:
                  TextStyle(
                    color:
                    _secondaryText,
                    fontSize: 14.5,
                    height: 1.6,
                  ),
                ),
              ],
            );

            final Widget button =
            _gradientButton(
              text:
              'Contact Us',
              icon:
              Icons.chat_rounded,
              onTap: () =>
                  _openUrl(
                    _whatsappChannel,
                  ),
            );

            if (wide) {
              return Row(
                children: [
                  Expanded(
                    child: copy,
                  ),
                  const SizedBox(
                    width: 25,
                  ),
                  button,
                ],
              );
            }

            return Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                copy,
                const SizedBox(
                  height: 20,
                ),
                button,
              ],
            );
          },
        ),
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
          _sectionHeading(
            eyebrow: 'CONTACT',
            title:
            'ScholarshipHive Edutancy',
            description:
            'Have questions about studying abroad? '
                'Our experienced consultants are ready '
                'to help you choose the right university, '
                'scholarship, and visa pathway.',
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
              final double width =
              constraints.maxWidth >=
                  950
                  ? (constraints.maxWidth -
                  28) /
                  3
                  : constraints.maxWidth >=
                  650
                  ? (constraints
                  .maxWidth -
                  14) /
                  2
                  : constraints
                  .maxWidth;

              final List<Widget>
              cards = [
                _socialCard(
                  title:
                  'Instagram',
                  subtitle:
                  'scholarshiphiveedutancy',
                  icon: Icons
                      .camera_alt_outlined,
                  imageUrl:
                  _instagramImage,
                  onTap: () =>
                      _openUrl(
                        _instagramUrl,
                      ),
                  accent:
                  _neonPurple,
                ),

                _socialCard(
                  title:
                  'WhatsApp',
                  subtitle:
                  'Chat & contact us',
                  icon:
                  Icons.chat_rounded,
                  imageUrl:
                  _whatsappImage,
                  onTap: () =>
                      _openUrl(
                        _whatsappChannel,
                      ),
                  accent:
                  _neonGreen,
                ),

                _socialCard(
                  title:
                  'Facebook',
                  subtitle:
                  'ScholarshipHive Edutancy',
                  icon:
                  Icons.facebook,
                  imageUrl:
                  _facebookImage,
                  onTap: () =>
                      _openUrl(
                        _facebookUrl,
                      ),
                  accent:
                  _neonBlue,
                ),
              ];

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: cards.map(
                      (card) {
                    return SizedBox(
                      width: width,
                      child: card,
                    );
                  },
                ).toList(),
              );
            },
          ),

          const SizedBox(
            height: 14,
          ),

          _contactRow(
            icon:
            Icons.phone_rounded,
            title:
            'Phone / WhatsApp',
            subtitle:
            _phone,
            onTap: () =>
                _openUrl(
                  'tel:$_phone',
                ),
          ),
        ],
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
        decoration:
        BoxDecoration(
          color:
          _cardColor.withOpacity(
            _isDark ? 0.94 : 0.98,
          ),
          borderRadius:
          BorderRadius.circular(22),
          border: Border.all(
            color:
            accent.withOpacity(0.14),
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
                  child:
                  Image.network(
                    imageUrl,
                    fit:
                    BoxFit.cover,
                    errorBuilder:
                        (
                        context,
                        error,
                        stackTrace,
                        ) {
                      return Container(
                        color: accent
                            .withOpacity(
                          0.08,
                        ),
                        alignment:
                        Alignment
                            .center,
                        child: Icon(
                          icon,
                          color:
                          accent,
                        ),
                      );
                    },
                  ),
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
                    Text(
                      title,
                      style:
                      TextStyle(
                        color:
                        _primaryText,
                        fontWeight:
                        FontWeight
                            .w900,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    Text(
                      subtitle,
                      style:
                      TextStyle(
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
        decoration:
        BoxDecoration(
          color:
          _cardColor.withOpacity(
            _isDark ? 0.94 : 0.98,
          ),
          borderRadius:
          BorderRadius.circular(20),
          border: Border.all(
            color:
            _neonBlue.withOpacity(
              0.13,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding:
              const EdgeInsets.all(12),
              decoration:
              BoxDecoration(
                color:
                _neonBlue.withOpacity(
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

            const SizedBox(
              width: 13,
            ),

            Expanded(
              child: Column(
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
                      fontWeight:
                      FontWeight.w800,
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
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons
                  .arrow_forward_ios_rounded,
              color:
              _neonBlue,
              size: 17,
            ),
          ],
        ),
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
          _sectionHeading(
            eyebrow: 'OUR OFFICES',
            title:
            'Visit ScholarshipHive',
            description:
            'Connect with our team at our '
                'office locations.',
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
              final double width =
              constraints.maxWidth >=
                  1050
                  ? (constraints.maxWidth -
                  28) /
                  3
                  : constraints.maxWidth >=
                  700
                  ? (constraints.maxWidth -
                  14) /
                  2
                  : constraints
                  .maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children:
                _offices.map(
                      (office) {
                    return SizedBox(
                      width: width,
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
    );
  }

  Widget _officeCard(
      _OfficeData office,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(20),
      decoration:
      BoxDecoration(
        color:
        _cardColor.withOpacity(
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
            decoration:
            BoxDecoration(
              color:
              _neonPurple.withOpacity(
                0.10,
              ),
              borderRadius:
              BorderRadius.circular(
                14,
              ),
            ),
            child: const Icon(
              Icons.location_on_rounded,
              color:
              _neonPurple,
            ),
          ),

          const SizedBox(
            height: 14,
          ),

          Text(
            office.title,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize: 17,
              fontWeight:
              FontWeight.w900,
            ),
          ),

          const SizedBox(
            height: 8,
          ),

          Text(
            office.address,
            style:
            TextStyle(
              color:
              _secondaryText,
              fontSize: 13.5,
              height: 1.55,
            ),
          ),

          const SizedBox(
            height: 16,
          ),

          InkWell(
            onTap: () =>
                _openUrl(
                  office.mapUrl,
                ),
            borderRadius:
            BorderRadius.circular(
              12,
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
                color:
                _neonPurple.withOpacity(
                  0.08,
                ),
                borderRadius:
                BorderRadius.circular(
                  12,
                ),
                border:
                Border.all(
                  color:
                  _neonPurple.withOpacity(
                    0.18,
                  ),
                ),
              ),
              child: const Row(
                mainAxisSize:
                MainAxisSize.min,
                children: [
                  Icon(
                    Icons.map_rounded,
                    color:
                    _neonPurple,
                    size: 18,
                  ),
                  SizedBox(
                    width: 7,
                  ),
                  Text(
                    'Maps ↗',
                    style:
                    TextStyle(
                      color:
                      _neonPurple,
                      fontWeight:
                      FontWeight
                          .w800,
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

  // =========================================================
  // FOOTER
  // SERVICES SECTION NOT INCLUDED
  // =========================================================

  Widget _buildFooter() {
    return _sectionShell(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        30,
      ),
      child: Container(
        width: double.infinity,
        padding:
        const EdgeInsets.all(24),
        decoration:
        BoxDecoration(
          color:
          _cardColor.withOpacity(
            _isDark ? 0.92 : 0.97,
          ),
          borderRadius:
          BorderRadius.circular(24),
          border: Border.all(
            color:
            _neonPurple.withOpacity(
              0.12,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text(
              'ScholarshipHive',
              style:
              TextStyle(
                color:
                _primaryText,
                fontSize: 23,
                fontWeight:
                FontWeight.w900,
              ),
            ),

            const Text(
              'Edutancy',
              style:
              TextStyle(
                color:
                _neonRed,
                fontSize: 23,
                fontWeight:
                FontWeight.w900,
              ),
            ),

            const SizedBox(
              height: 9,
            ),

            Text(
              'Study Abroad, Scholarships & Visa Consultants',
              style:
              TextStyle(
                color:
                _secondaryText,
                fontSize: 13.5,
                height: 1.5,
              ),
            ),

            const SizedBox(
              height: 18,
            ),

            Container(
              height: 1,
              color:
              _neonBlue.withOpacity(
                0.10,
              ),
            ),

            const SizedBox(
              height: 18,
            ),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _footerChip(
                  icon:
                  Icons.home_rounded,
                  text: 'Home',
                ),
                _footerChip(
                  icon:
                  Icons.school_rounded,
                  text:
                  'Scholarships',
                ),
                _footerChip(
                  icon:
                  Icons.groups_rounded,
                  text: 'Our Team',
                ),
                _footerChip(
                  icon:
                  Icons.privacy_tip_rounded,
                  text:
                  'Privacy Policy',
                ),
                _footerChip(
                  icon:
                  Icons.contact_phone_rounded,
                  text: 'Contact',
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              'Lahore • Islamabad • Minchinabad',
              style:
              TextStyle(
                color:
                _secondaryText,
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

  Widget _footerChip({
    required IconData icon,
    required String text,
  }) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 8,
      ),
      decoration:
      BoxDecoration(
        color:
        _neonBlue.withOpacity(
          0.06,
        ),
        borderRadius:
        BorderRadius.circular(11),
        border: Border.all(
          color:
          _neonBlue.withOpacity(
            0.12,
          ),
        ),
      ),
      child: Row(
        mainAxisSize:
        MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: _neonBlue,
          ),
          const SizedBox(
            width: 6,
          ),
          Text(
            text,
            style:
            TextStyle(
              color:
              _primaryText,
              fontSize: 11,
              fontWeight:
              FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // COMMON UI
  // =========================================================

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
              decoration:
              BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    _neonBlue,
                    _neonPurple,
                  ],
                ),
                borderRadius:
                BorderRadius.circular(
                  50,
                ),
              ),
            ),

            const SizedBox(
              width: 10,
            ),

            Text(
              eyebrow,
              style:
              const TextStyle(
                color:
                _neonBlue,
                fontSize: 11,
                fontWeight:
                FontWeight.w900,
                letterSpacing:
                1.7,
              ),
            ),
          ],
        ),

        const SizedBox(
          height: 12,
        ),

        Text(
          title,
          style:
          TextStyle(
            color:
            _primaryText,
            fontSize: 30,
            height: 1.15,
            fontWeight:
            FontWeight.w900,
          ),
        ),

        const SizedBox(
          height: 10,
        ),

        Text(
          description,
          style:
          TextStyle(
            color:
            _secondaryText,
            fontSize: 14.5,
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
      mainAxisSize:
      MainAxisSize.min,
      children: [
        Container(
          padding:
          const EdgeInsets.all(8),
          decoration:
          BoxDecoration(
            color:
            accent.withOpacity(0.10),
            borderRadius:
            BorderRadius.circular(
              10,
            ),
            border:
            Border.all(
              color:
              accent.withOpacity(
                0.20,
              ),
            ),
          ),
          child: Icon(
            icon,
            color: accent,
            size: 17,
          ),
        ),

        const SizedBox(
          width: 10,
        ),

        Text(
          text,
          style:
          TextStyle(
            color: accent,
            fontSize: 11,
            fontWeight:
            FontWeight.w900,
            letterSpacing:
            1.2,
          ),
        ),
      ],
    );
  }

  Widget _infoBadge({
    required IconData icon,
    required String title,
    required String value,
    required Color accent,
  }) {
    return Container(
      constraints:
      const BoxConstraints(
        minWidth: 190,
        maxWidth: 300,
      ),
      padding:
      const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 13,
      ),
      decoration:
      BoxDecoration(
        color:
        _cardColor.withOpacity(
          _isDark ? 0.90 : 0.96,
        ),
        borderRadius:
        BorderRadius.circular(15),
        border:
        Border.all(
          color:
          accent.withOpacity(0.14),
        ),
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            padding:
            const EdgeInsets.all(8),
            decoration:
            BoxDecoration(
              color:
              accent.withOpacity(0.09),
              borderRadius:
              BorderRadius.circular(
                10,
              ),
            ),
            child: Icon(
              icon,
              color: accent,
              size: 17,
            ),
          ),

          const SizedBox(
            width: 9,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  title,
                  style:
                  TextStyle(
                    color:
                    _secondaryText,
                    fontSize: 10,
                    fontWeight:
                    FontWeight.w800,
                    letterSpacing:
                    0.5,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  value,
                  style:
                  TextStyle(
                    color:
                    _primaryText,
                    fontSize: 12,
                    fontWeight:
                    FontWeight.w800,
                    height: 1.35,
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
          decoration:
          BoxDecoration(
            borderRadius:
            BorderRadius.circular(
              18,
            ),
            gradient:
            const LinearGradient(
              colors: [
                _neonBlue,
                _neonPurple,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color:
                _neonBlue.withOpacity(
                  0.18,
                ),
                blurRadius: 18,
                offset:
                const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize:
            MainAxisSize.min,
            children: [
              Icon(
                icon,
                color:
                Colors.white,
                size: 18,
              ),
              const SizedBox(
                width: 9,
              ),
              Text(
                text,
                style:
                const TextStyle(
                  color:
                  Colors.white,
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

  // =========================================================
  // URL
  // =========================================================

  Future<void> _openUrl(
      String url,
      ) async {
    final Uri uri =
    Uri.parse(url);

    try {
      final bool launched =
      await launchUrl(
        uri,
        mode: LaunchMode
            .externalApplication,
      );

      if (!launched &&
          mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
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

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not open this link.',
          ),
        ),
      );
    }
  }
}

// ===========================================================
// PRIVACY DATA
// ===========================================================

class _PrivacySection {
  final String number;
  final String title;
  final Color accent;
  final List<String> paragraphs;
  final List<String> bullets;
  final List<_PrivacySubSection> subsections;
  final String? notice;

  const _PrivacySection({
    required this.number,
    required this.title,
    required this.accent,
    this.paragraphs =
    const [],
    this.bullets =
    const [],
    this.subsections =
    const [],
    this.notice,
  });
}

class _PrivacySubSection {
  final String title;
  final String? description;
  final List<String> bullets;

  const _PrivacySubSection({
    required this.title,
    this.description,
    this.bullets =
    const [],
  });
}

final List<_PrivacySection>
_privacySections = [
  _PrivacySection(
    number: '01',
    title: 'Who We Are',
    accent: _neonBlue,
    paragraphs: [
      'ScholarshipHive Edutancy is an international education consultancy that provides guidance for:',
    ],
    bullets: [
      'Study Visas',
      'Scholarship Applications',
      'Tourist Visas',
      'IELTS Preparation',
      'International Tours',
      'Student Counselling',
    ],
    subsections: [
      _PrivacySubSection(
        title: 'Our Mission',
        description:
        'Our mission is to help students and travelers achieve their international education and travel goals through professional guidance.',
      ),
    ],
  ),

  _PrivacySection(
    number: '02',
    title:
    'Privacy Policy and Information We Collect',
    accent: _neonPurple,
    subsections: [
      _PrivacySubSection(
        title: 'Personal Information',
        bullets: [
          'Full Name',
          'Email Address',
          'Phone Number',
          'WhatsApp Number',
          'Country',
          'Educational Background',
          'Documents voluntarily submitted by you',
        ],
      ),
      _PrivacySubSection(
        title: 'Technical Information',
        description:
        'When you visit our website, we may automatically collect:',
        bullets: [
          'IP Address',
          'Browser Type',
          'Device Information',
          'Operating System',
          'Pages Visited',
          'Date & Time of Visit',
          'Referral Source',
        ],
      ),
    ],
  ),

  _PrivacySection(
    number: '03',
    title: 'How We Use Your Information',
    accent: _neonBlue,
    paragraphs: [
      'We use your information to:',
    ],
    bullets: [
      'Respond to your inquiries',
      'Provide study abroad consultation',
      'Process scholarship applications',
      'Assist with visa guidance',
      'Improve our website',
      'Send updates regarding our services',
      'Prevent fraud and spam',
      'Maintain website security',
      'Comply with legal obligations',
    ],
  ),

  _PrivacySection(
    number: '04',
    title: 'Contact Forms',
    accent: _neonRed,
    paragraphs: [
      'When you submit any contact form on our website, we collect the information you provide so we can respond to your request.',
    ],
    notice:
    'We never sell your personal information to third parties.',
  ),

  _PrivacySection(
    number: '05',
    title: 'Cookies',
    accent: _neonPurple,
    paragraphs: [
      'Our website uses cookies to:',
    ],
    bullets: [
      'Improve website performance',
      'Remember user preferences',
      'Analyze website traffic',
      'Enhance user experience',
      'Display relevant advertisements where applicable',
    ],
    subsections: [
      _PrivacySubSection(
        title: 'Cookie Settings',
        description:
        'You can disable cookies anytime through your browser settings.',
      ),
    ],
  ),

  _PrivacySection(
    number: '06',
    title: 'Google Analytics',
    accent: _neonBlue,
    paragraphs: [
      'We may use Google Analytics to understand how visitors use our website. Google Analytics may collect anonymous information such as:',
    ],
    bullets: [
      'Pages visited',
      'Time spent on pages',
      'Device type',
      'Browser information',
      'Country',
    ],
    subsections: [
      _PrivacySubSection(
        title: 'Purpose',
        description:
        'This information helps us improve our services.',
      ),
    ],
  ),

  _PrivacySection(
    number: '07',
    title: 'Google AdSense',
    accent: _neonRed,
    paragraphs: [
      'Our website may display advertisements through Google AdSense. Google and its partners may use cookies to display personalized advertisements based on previous visits to this or other websites.',
      'You can manage your advertising preferences through your Google account.',
    ],
  ),

  _PrivacySection(
    number: '08',
    title: 'Email Communications',
    accent: _neonPurple,
    paragraphs: [
      'If you subscribe to our newsletter or contact us, we may send:',
    ],
    bullets: [
      'Scholarship Updates',
      'Visa Updates',
      'Educational Opportunities',
      'Important Announcements',
    ],
    subsections: [
      _PrivacySubSection(
        title: 'Unsubscribe',
        description:
        'You may unsubscribe at any time.',
      ),
    ],
  ),

  _PrivacySection(
    number: '09',
    title: 'Third-Party Links',
    accent: _neonBlue,
    paragraphs: [
      'Our website may contain links to:',
    ],
    bullets: [
      'Universities',
      'Scholarship Portals',
      'Government Websites',
      'Embassy Websites',
      'External Educational Resources',
    ],
    subsections: [
      _PrivacySubSection(
        title:
        'Third-Party Responsibility',
        description:
        'We are not responsible for the privacy practices or content of third-party websites. Please review their privacy policies before providing personal information.',
      ),
    ],
  ),

  _PrivacySection(
    number: '10',
    title: 'Data Security',
    accent: _neonGreen,
    paragraphs: [
      'We implement reasonable technical and organizational measures to protect your personal information against:',
    ],
    bullets: [
      'Unauthorized Access',
      'Data Loss',
      'Misuse',
      'Alteration',
      'Disclosure',
    ],
    subsections: [
      _PrivacySubSection(
        title:
        'Important Security Notice',
        description:
        'While we strive to protect your data, no method of internet transmission or electronic storage is completely secure.',
      ),
    ],
  ),

  _PrivacySection(
    number: '11',
    title: 'Children’s Privacy',
    accent: _neonRed,
    paragraphs: [
      'Our services are not intended for children under the age of 13. We do not knowingly collect personal information from children.',
      'If you believe a child has submitted personal information to us, please contact us so we can remove it.',
    ],
  ),

  _PrivacySection(
    number: '12',
    title:
    'Your Privacy Rights Under This Privacy Policy',
    accent: _neonPurple,
    paragraphs: [
      'Depending on applicable laws, you may have the right to:',
    ],
    bullets: [
      'Request access to your personal data',
      'Request correction of inaccurate information',
      'Request deletion of your information',
      'Withdraw consent',
      'Object to certain processing activities',
    ],
    subsections: [
      _PrivacySubSection(
        title: 'Exercising Your Rights',
        description:
        'To exercise these rights, please contact us.',
      ),
    ],
  ),

  _PrivacySection(
    number: '13',
    title: 'Information Sharing',
    accent: _neonBlue,
    paragraphs: [
      'We do not sell or rent your personal information. We may share information only when:',
    ],
    bullets: [
      'Required by law',
      'Required for legal proceedings',
      'Necessary to provide requested services',
      'Necessary to protect our legal rights',
    ],
  ),

  _PrivacySection(
    number: '14',
    title: 'Data Retention',
    accent: _neonPurple,
    paragraphs: [
      'We retain your personal information only as long as necessary for:',
    ],
    bullets: [
      'Providing consultancy services',
      'Legal compliance',
      'Business records',
      'Resolving disputes',
    ],
  ),

  _PrivacySection(
    number: '15',
    title: 'Changes to This Privacy Policy',
    accent: _neonRed,
    paragraphs: [
      'We may update this Privacy Policy at any time. Any updates will be posted on this page along with the revised “Last Updated” date.',
      'We encourage visitors to review this page periodically.',
    ],
  ),

  _PrivacySection(
    number: '16',
    title:
    'Contact Us About Our Privacy Policy',
    accent: _neonGreen,
    paragraphs: [
      'If you have any questions regarding this Privacy Policy or your personal information, please contact us through the contact information available on our website.',
    ],
  ),
];

// ===========================================================
// OFFICES
// ===========================================================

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

const List<_OfficeData> _offices = [
  _OfficeData(
    title: 'Lahore Office',
    address:
    '4, Block R, 3 Khayaban-e-Firdousi, Block R3 Block R 3 Phase 2 Johar Town, Lahore, 54782, Pakistan',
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

// ===========================================================
// ANIMATED BACKGROUND
// ===========================================================

class _PrivacyNeonBackground
    extends StatefulWidget {
  const _PrivacyNeonBackground();

  @override
  State<_PrivacyNeonBackground>
  createState() =>
      _PrivacyNeonBackgroundState();
}

class _PrivacyNeonBackgroundState
    extends State<_PrivacyNeonBackground>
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (
          context,
          child,
          ) {
        return CustomPaint(
          painter:
          _PrivacyNeonPainter(
            progress:
            _controller.value,
          ),
        );
      },
    );
  }
}

class _PrivacyNeonPainter
    extends CustomPainter {
  final double progress;

  _PrivacyNeonPainter({
    required this.progress,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final bool isDark =
        ThemeController.themeMode
            .value ==
            ThemeMode.dark;

    final Paint gridPaint =
    Paint()
      ..color =
      (isDark
          ? _neonBlue
          : const Color(
        0xFF77B8E6,
      ))
          .withOpacity(
        isDark ? 0.045 : 0.023,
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

    final Offset blueCenter =
    Offset(
      size.width * 0.13 +
          math.sin(
            progress *
                math.pi *
                2,
          ) *
              25,
      size.height * 0.12,
    );

    final Paint blueGlow =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          _neonBlue.withOpacity(
            isDark ? 0.075 : 0.025,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: blueCenter,
          radius: 240,
        ),
      );

    canvas.drawCircle(
      blueCenter,
      240,
      blueGlow,
    );

    final Offset purpleCenter =
    Offset(
      size.width * 0.86,
      size.height * 0.82 +
          math.cos(
            progress *
                math.pi *
                2,
          ) *
              25,
    );

    final Paint purpleGlow =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          _neonPurple
              .withOpacity(
            isDark ? 0.065 : 0.024,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: purpleCenter,
          radius: 260,
        ),
      );

    canvas.drawCircle(
      purpleCenter,
      260,
      purpleGlow,
    );

    final Paint redGlow =
    Paint()
      ..shader =
      RadialGradient(
        colors: [
          _neonRed.withOpacity(
            isDark ? 0.025 : 0.012,
          ),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(
            size.width * 0.52,
            size.height * 0.42,
          ),
          radius: 170,
        ),
      );

    canvas.drawCircle(
      Offset(
        size.width * 0.52,
        size.height * 0.42,
      ),
      170,
      redGlow,
    );
  }

  @override
  bool shouldRepaint(
      covariant _PrivacyNeonPainter
      oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress;
  }
}