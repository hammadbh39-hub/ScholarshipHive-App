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

const String _whatsappChannel =
    'https://www.whatsapp.com/channel/0029VaCWalZ7YSd3vuVNDR3K';

const String _instagramUrl =
    'https://www.instagram.com/scholarshiphiveedutancy/';

const String _facebookUrl =
    'https://www.facebook.com/AbdulWahabTBO/';

const String _phone = '+923111101421';

class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key});

  @override
  State<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> {
  final GlobalKey _teamKey = GlobalKey();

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
        final bool isDark = mode == ThemeMode.dark;

        return Scaffold(
          backgroundColor:
          isDark ? _darkBackground : _lightBackground,

          drawer: const AppDrawer(
            currentPage: 'Team',
          ),

          appBar: AppBar(
            backgroundColor:
            isDark ? _darkBackground : _lightBackground,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: false,
            iconTheme: IconThemeData(
              color: isDark ? _darkWhite : _lightText,
            ),
            title: Text(
              'Our Team',
              style: TextStyle(
                color: isDark ? _darkWhite : _lightText,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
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
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded,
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
                child: _TeamNeonBackground(),
              ),

              Positioned.fill(
                child: Container(
                  color: _background.withOpacity(
                    isDark ? 0.80 : 0.93,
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
                      _buildTeamSection(),
                      _buildCta(),
                      _buildOffices(),
                      _buildContact(),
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
            icon: const Icon(
              Icons.chat_rounded,
            ),
            label: const Text(
              'WhatsApp',
              style: TextStyle(
                fontWeight: FontWeight.w900,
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
      35,
      18,
      35,
    ),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints:
          const BoxConstraints(
            maxWidth: 1250,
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
      padding: const EdgeInsets.fromLTRB(
        18,
        22,
        18,
        34,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool wide =
              constraints.maxWidth >= 850;

          final Widget textContent = Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _topLabel(
                icon: Icons.groups_rounded,
                text:
                'THE PEOPLE BEHIND YOUR APPLICATION',
                accent: _neonBlue,
              ),

              const SizedBox(height: 20),

              Text(
                'Meet our',
                style: TextStyle(
                  color: _primaryText,
                  fontSize: wide ? 55 : 40,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                  letterSpacing: -1.6,
                ),
              ),

              Text(
                'study abroad consultants team',
                style: TextStyle(
                  color: _neonRed,
                  fontSize: wide ? 55 : 40,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                  letterSpacing: -1.6,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'guiding your journey',
                style: TextStyle(
                  color: _primaryText,
                  fontSize: wide ? 36 : 28,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Meet our study abroad consultants team, '
                    'dedicated to helping students with profile '
                    'assessment, university selection, '
                    'scholarships, applications, and visa '
                    'guidance. Our experienced consultants '
                    'provide clear, personalized support at '
                    'every stage of the study abroad journey.',
                style: TextStyle(
                  color: _secondaryText,
                  fontSize: 16,
                  height: 1.7,
                ),
              ),

              const SizedBox(height: 25),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _gradientButton(
                    text: 'Meet Our Team',
                    icon: Icons.groups_rounded,
                    onTap: _scrollToTeam,
                  ),
                  _outlineButton(
                    text: 'Book Consultation',
                    icon: Icons.chat_rounded,
                    onTap: () =>
                        _openUrl(_whatsappChannel),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              Container(
                padding:
                const EdgeInsets.only(
                  top: 19,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color:
                      _neonBlue.withOpacity(
                        _isDark ? 0.16 : 0.20,
                      ),
                    ),
                  ),
                ),
                child: const Wrap(
                  spacing: 30,
                  runSpacing: 18,
                  children: [
                    _HeroStat(
                      number: '19',
                      text: 'team members',
                    ),
                    _HeroStat(
                      number: '01',
                      text: 'student-focused team',
                    ),
                    _HeroStat(
                      number: '360°',
                      text: 'application support',
                    ),
                  ],
                ),
              ),
            ],
          );

          final Widget founderImage =
          _buildFounderImage();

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
                  flex: 8,
                  child: founderImage,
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
              founderImage,
            ],
          );
        },
      ),
    );
  }

  Widget _buildFounderImage() {
    return Container(
      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: _neonBlue.withOpacity(
              _isDark ? 0.13 : 0.08,
            ),
            blurRadius: 32,
            spreadRadius: 2,
            offset: const Offset(0, 15),
          ),
          BoxShadow(
            color:
            _neonPurple.withOpacity(
              _isDark ? 0.08 : 0.05,
            ),
            blurRadius: 45,
            offset:
            const Offset(0, 24),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(32),
        child: AspectRatio(
          aspectRatio: 0.90,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/onwer.jpeg',
                fit: BoxFit.cover,
                loadingBuilder:
                    (
                    context,
                    child,
                    progress,
                    ) {
                  if (progress == null) {
                    return child;
                  }

                  return Container(
                    color: _cardColor,
                    alignment:
                    Alignment.center,
                    child:
                    const CircularProgressIndicator(
                      color: _neonBlue,
                    ),
                  );
                },
                errorBuilder:
                    (
                    context,
                    error,
                    stackTrace,
                    ) {
                  return Container(
                    color: _cardColor,
                    alignment:
                    Alignment.center,
                    child: Icon(
                      Icons.person_rounded,
                      size: 80,
                      color:
                      _secondaryText,
                    ),
                  );
                },
              ),

              Positioned(
                left: 18,
                right: 18,
                bottom: 18,
                child: Container(
                  padding:
                  const EdgeInsets.all(15),
                  decoration:
                  BoxDecoration(
                    color: Colors.black
                        .withOpacity(0.58),
                    borderRadius:
                    BorderRadius.circular(
                      18,
                    ),
                    border: Border.all(
                      color: _neonBlue
                          .withOpacity(
                        0.28,
                      ),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons
                            .verified_rounded,
                        color: _neonBlue,
                        size: 20,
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
                              'Abdul Wahab',
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight
                                    .w900,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(
                              height: 3,
                            ),
                            Text(
                              'C.E.O',
                              style:
                              TextStyle(
                                color:
                                _neonBlue,
                                fontWeight:
                                FontWeight
                                    .w700,
                                fontSize: 12,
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
  // TEAM
  // =========================================================

  Widget _buildTeamSection() {
    return Container(
      key: _teamKey,
      child: _sectionShell(
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            _sectionHeading(
              eyebrow: 'OUR TEAM',
              title:
              'Meet Our Study Abroad Consultants Team',
              description:
              'Meet our study abroad consultants team, '
                  'dedicated to guiding students through '
                  'profile assessment, university selection, '
                  'scholarship applications, visa processing, '
                  'and their journey toward studying abroad.',
            ),

            const SizedBox(height: 26),

            LayoutBuilder(
              builder: (
                  context,
                  constraints,
                  ) {
                int columns;

                if (constraints.maxWidth >=
                    1150) {
                  columns = 4;
                } else if (constraints.maxWidth >=
                    750) {
                  columns = 3;
                } else if (constraints.maxWidth >=
                    500) {
                  columns = 2;
                } else {
                  columns = 1;
                }

                const double gap = 15;

                final double width =
                    (constraints.maxWidth -
                        ((columns - 1) *
                            gap)) /
                        columns;

                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: _teamMembers
                      .asMap()
                      .entries
                      .map(
                        (entry) {
                      final int index =
                          entry.key;

                      final _TeamMember member =
                          entry.value;

                      return SizedBox(
                        width: width,
                        child:
                        _teamCard(
                          member,
                          index,
                        ),
                      );
                    },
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

  Widget _teamCard(
      _TeamMember member,
      int index,
      ) {
    final Color accent =
    _teamAccent(index);

    return TweenAnimationBuilder<double>(
      duration: Duration(
        milliseconds:
        450 + (index * 35),
      ),
      tween: Tween(
        begin: 0.92,
        end: 1.0,
      ),
      curve: Curves.easeOutBack,
      builder: (
          context,
          scale,
          child,
          ) {
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color:
          _cardColor.withOpacity(
            _isDark ? 0.94 : 0.98,
          ),
          borderRadius:
          BorderRadius.circular(22),
          border: Border.all(
            color: accent.withOpacity(
              _isDark ? 0.18 : 0.13,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color:
              accent.withOpacity(
                _isDark ? 0.045 : 0.025,
              ),
              blurRadius: 24,
              offset:
              const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 0.95,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius:
                      const BorderRadius.only(
                        topLeft:
                        Radius.circular(
                          22,
                        ),
                        topRight:
                        Radius.circular(
                          22,
                        ),
                      ),
                      child:
                      Image.network(
                        member.imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder:
                            (
                            context,
                            child,
                            loadingProgress,
                            ) {
                          if (loadingProgress ==
                              null) {
                            return child;
                          }

                          return Container(
                            color: accent
                                .withOpacity(
                              0.05,
                            ),
                            alignment:
                            Alignment
                                .center,
                            child:
                            CircularProgressIndicator(
                              color:
                              accent,
                            ),
                          );
                        },
                        errorBuilder:
                            (
                            context,
                            error,
                            stackTrace,
                            ) {
                          return Container(
                            color: accent
                                .withOpacity(
                              0.06,
                            ),
                            alignment:
                            Alignment
                                .center,
                            child: Icon(
                              Icons
                                  .person_outline_rounded,
                              size: 60,
                              color:
                              accent,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration:
                      BoxDecoration(
                        color: Colors.black
                            .withOpacity(
                          0.55,
                        ),
                        borderRadius:
                        BorderRadius
                            .circular(
                          11,
                        ),
                        border: Border.all(
                          color: accent
                              .withOpacity(
                            0.32,
                          ),
                        ),
                      ),
                      child: Text(
                        member.number,
                        style: TextStyle(
                          color:
                          accent,
                          fontWeight:
                          FontWeight
                              .w900,
                          fontSize: 11,
                          letterSpacing:
                          0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding:
              const EdgeInsets.fromLTRB(
                16,
                15,
                16,
                17,
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    member.name,
                    maxLines: 1,
                    overflow:
                    TextOverflow
                        .ellipsis,
                    style: TextStyle(
                      color:
                      _primaryText,
                      fontSize: 17,
                      fontWeight:
                      FontWeight.w900,
                    ),
                  ),

                  const SizedBox(
                    height: 7,
                  ),

                  Container(
                    padding:
                    const EdgeInsets
                        .symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration:
                    BoxDecoration(
                      color: accent
                          .withOpacity(
                        0.09,
                      ),
                      borderRadius:
                      BorderRadius
                          .circular(
                        9,
                      ),
                    ),
                    child: Text(
                      member.role,
                      maxLines: 1,
                      overflow:
                      TextOverflow
                          .ellipsis,
                      style: TextStyle(
                        color:
                        accent,
                        fontSize: 11,
                        fontWeight:
                        FontWeight.w800,
                      ),
                    ),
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
  // CTA
  // =========================================================

  Widget _buildCta() {
    return _sectionShell(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        20,
        18,
        38,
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
              _neonBlue.withOpacity(
                _isDark ? 0.14 : 0.08,
              ),
              _neonPurple.withOpacity(
                _isDark ? 0.14 : 0.08,
              ),
              _neonRed.withOpacity(
                _isDark ? 0.09 : 0.06,
              ),
            ],
            begin:
            Alignment.topLeft,
            end:
            Alignment.bottomRight,
          ),
          border: Border.all(
            color: _neonBlue.withOpacity(
              0.20,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color:
              _neonBlue.withOpacity(
                0.08,
              ),
              blurRadius: 30,
              spreadRadius: 2,
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (
              context,
              constraints,
              ) {
            final bool wide =
                constraints.maxWidth >= 760;

            final Widget copy = Column(
              crossAxisAlignment:
              CrossAxisAlignment
                  .start,
              children: [
                Text(
                  'Want to work with our team?',
                  style: TextStyle(
                    color:
                    _primaryText,
                    fontSize:
                    wide ? 31 : 26,
                    height: 1.12,
                    fontWeight:
                    FontWeight
                        .w900,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Text(
                  'Start with a profile review and '
                      'a realistic route forward.',
                  style: TextStyle(
                    color:
                    _secondaryText,
                    fontSize: 15,
                    height: 1.55,
                  ),
                ),
              ],
            );

            final Widget button =
            _gradientButton(
              text:
              'Book a Consultation',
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
                'office locations for student '
                'consultation and guidance.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (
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
                  ? (constraints
                  .maxWidth -
                  14) /
                  2
                  : constraints
                  .maxWidth;

              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: _offices.map(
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
        boxShadow: [
          BoxShadow(
            color:
            _neonPurple.withOpacity(
              _isDark ? 0.035 : 0.018,
            ),
            blurRadius: 22,
            offset:
            const Offset(0, 10),
          ),
        ],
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

          const SizedBox(height: 17),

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
                color: _neonPurple
                    .withOpacity(
                  0.08,
                ),
                borderRadius:
                BorderRadius.circular(
                  12,
                ),
                border: Border.all(
                  color: _neonPurple
                      .withOpacity(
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
                  SizedBox(width: 7),
                  Text(
                    'Maps ↗',
                    style: TextStyle(
                      color:
                      _neonPurple,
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
            eyebrow: 'GET IN TOUCH',
            title:
            'Connect with our team',
            description:
            'Have questions about studying abroad? '
                'Contact ScholarshipHive Edutancy and '
                'get support from our consultants.',
          ),

          const SizedBox(height: 22),

          LayoutBuilder(
            builder: (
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
                  ? (constraints.maxWidth -
                  14) /
                  2
                  : constraints
                  .maxWidth;

              final List<Widget> cards = [
                _socialCard(
                  title: 'Instagram',
                  subtitle:
                  'scholarshiphiveedutancy',
                  icon: Icons
                      .camera_alt_outlined,
                  imageUrl:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-19-2026-02_07_33-AM.png',
                  onTap: () =>
                      _openUrl(
                        _instagramUrl,
                      ),
                  accent:
                  _neonPurple,
                ),

                _socialCard(
                  title: 'WhatsApp',
                  subtitle:
                  'Chat & apply with us',
                  icon:
                  Icons.chat_rounded,
                  imageUrl:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-08_20_06-PM.png',
                  onTap: () =>
                      _openUrl(
                        _whatsappChannel,
                      ),
                  accent:
                  _neonGreen,
                ),

                _socialCard(
                  title: 'Facebook',
                  subtitle:
                  'ScholarshipHive Edutancy',
                  icon:
                  Icons.facebook,
                  imageUrl:
                  'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/ChatGPT-Image-Aug-18-2026-09_18_56-PM.png',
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
                children:
                cards.map(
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

          const SizedBox(height: 14),

          _contactRow(
            icon:
            Icons.phone_rounded,
            title:
            'Phone / WhatsApp',
            subtitle: _phone,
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
            color: accent.withOpacity(
              0.14,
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
                      style: TextStyle(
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
                CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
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

  // =========================================================
  // FOOTER
  // SERVICES SECTION NOT INCLUDED
  // =========================================================

  Widget _buildFooter() {
    return _sectionShell(
      padding:
      const EdgeInsets.fromLTRB(
        18,
        22,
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
              style: TextStyle(
                color: _primaryText,
                fontSize: 23,
                fontWeight:
                FontWeight.w900,
              ),
            ),

            const Text(
              'Edutancy',
              style: TextStyle(
                color: _neonRed,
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
              style: TextStyle(
                color:
                _secondaryText,
                height: 1.5,
                fontSize: 13.5,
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
                  icon: Icons
                      .travel_explore_rounded,
                  text:
                  'Study Abroad',
                ),
                _footerChip(
                  icon:
                  Icons.groups_rounded,
                  text: 'Our Team',
                ),
                _footerChip(
                  icon: Icons
                      .contact_phone_rounded,
                  text: 'Contact',
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              'Lahore • Islamabad • Minchinabad',
              style: TextStyle(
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
            style: TextStyle(
              color: _primaryText,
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
                color: _neonBlue,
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
          style: TextStyle(
            color: _primaryText,
            fontSize: 30,
            height: 1.15,
            fontWeight:
            FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),

        const SizedBox(
          height: 10,
        ),

        Text(
          description,
          style: TextStyle(
            color: _secondaryText,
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
            border: Border.all(
              color:
              accent.withOpacity(0.20),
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
          style: TextStyle(
            color: accent,
            fontSize: 11,
            fontWeight:
            FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
      ],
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
          const EdgeInsets
              .symmetric(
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
                color: Colors.white,
                size: 18,
              ),
              const SizedBox(
                width: 9,
              ),
              Text(
                text,
                style:
                const TextStyle(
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
        const EdgeInsets
            .symmetric(
          horizontal: 18,
          vertical: 14,
        ),
        side: BorderSide(
          color:
          _neonBlue.withOpacity(
            0.24,
          ),
        ),
        shape:
        RoundedRectangleBorder(
          borderRadius:
          BorderRadius.circular(
            18,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // HELPERS
  // =========================================================

  Color _teamAccent(int index) {
    const List<Color> accents = [
      _neonBlue,
      _neonPurple,
      _neonRed,
      _neonGreen,
    ];

    return accents[
    index % accents.length];
  }

  void _scrollToTeam() {
    final BuildContext? target =
        _teamKey.currentContext;

    if (target == null) {
      return;
    }

    Scrollable.ensureVisible(
      target,
      duration:
      const Duration(
        milliseconds: 650,
      ),
      curve:
      Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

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
// TEAM DATA
// ===========================================================

class _TeamMember {
  final String number;
  final String name;
  final String role;
  final String imageUrl;

  const _TeamMember({
    required this.number,
    required this.name,
    required this.role,
    required this.imageUrl,
  });
}

const List<_TeamMember> _teamMembers = [
  _TeamMember(
    number: '01',
    name: 'Abdul Wahab',
    role: 'C.E.O',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/onwer.jpeg',
  ),
  _TeamMember(
    number: '02',
    name: 'Ali Shahbaz',
    role: 'Country Head',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-16-at-6.10.11-PM.jpeg',
  ),
  _TeamMember(
    number: '03',
    name: 'Ansa Asim',
    role: 'Managing Director',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-12-at-8.03.33-PM-1.jpeg',
  ),
  _TeamMember(
    number: '04',
    name: 'Mozzam Fayyaz',
    role: 'Head of Marketing',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-18-at-5.55.56-PM.jpeg',
  ),
  _TeamMember(
    number: '05',
    name: 'Talha Ahmed',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-12-at-8.03.34-PM-1.jpeg',
  ),
  _TeamMember(
    number: '06',
    name: 'Mujjasam',
    role: 'Processing Officer',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-15-at-7.07.38-AM.jpeg',
  ),
  _TeamMember(
    number: '07',
    name: 'Umair',
    role: 'Business Development',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-15-at-7.07.35-AM.jpeg',
  ),
  _TeamMember(
    number: '08',
    name: 'Awais',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-15-at-7.07.33-AM.jpeg',
  ),
  _TeamMember(
    number: '09',
    name: 'Nimra',
    role: 'Processing Officer',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-15-at-7.07.32-AM.jpeg',
  ),
  _TeamMember(
    number: '10',
    name: 'Mubeen Fatima',
    role: 'Processing Officer',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-15-at-7.07.31-AM.jpeg',
  ),
  _TeamMember(
    number: '11',
    name: 'Khadija Mir',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-12-at-8.03.32-PM-1.jpeg',
  ),
  _TeamMember(
    number: '12',
    name: 'Salahuddin',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-12-at-8.03.31-PM-1.jpeg',
  ),
  _TeamMember(
    number: '13',
    name: 'Maryam',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-12-at-8.03.30-PM-1.jpeg',
  ),
  _TeamMember(
    number: '14',
    name: 'Amna',
    role: 'Content Creator',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-12-at-8.03.28-PM-1.jpeg',
  ),
  _TeamMember(
    number: '15',
    name: 'Inza Riaz',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-10-at-12.18.35-PM-1.jpeg',
  ),
  _TeamMember(
    number: '16',
    name: 'Usman Riaz',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-10-at-12.18.34-PM-2.jpeg',
  ),
  _TeamMember(
    number: '17',
    name: 'Suneya Irshad',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-10-at-12.18.34-PM-1-1.jpeg',
  ),
  _TeamMember(
    number: '18',
    name: 'Syed Daniyal Naqvi',
    role: 'JOB TITLE',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-10-at-12.18.33-PM-2.jpeg',
  ),
  _TeamMember(
    number: '19',
    name: 'Ali Haider',
    role: 'Student Counsellor',
    imageUrl:
    'https://scholarshiphiveedutancy.com/wp-content/uploads/2026/08/WhatsApp-Image-2026-08-10-at-12.18.33-PM-1-1.jpeg',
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

// ===========================================================
// HERO STAT
// ===========================================================

class _HeroStat extends StatelessWidget {
  final String number;
  final String text;

  const _HeroStat({
    required this.number,
    required this.text,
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
        Text(
          number,
          style: const TextStyle(
            color: _neonBlue,
            fontSize: 18,
            fontWeight:
            FontWeight.w900,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          text,
          style: TextStyle(
            color: isDark
                ? _darkSecondary
                : _lightSecondary,
            fontSize: 11.5,
          ),
        ),
      ],
    );
  }
}

// ===========================================================
// ANIMATED BACKGROUND
// ===========================================================

class _TeamNeonBackground
    extends StatefulWidget {
  const _TeamNeonBackground();

  @override
  State<_TeamNeonBackground> createState() =>
      _TeamNeonBackgroundState();
}

class _TeamNeonBackgroundState
    extends State<_TeamNeonBackground>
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
          painter: _TeamNeonPainter(
            progress:
            _controller.value,
          ),
        );
      },
    );
  }
}

class _TeamNeonPainter
    extends CustomPainter {
  final double progress;

  _TeamNeonPainter({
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
        isDark ? 0.045 : 0.024,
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
      size.width * 0.16 +
          math.sin(
            progress *
                math.pi *
                2,
          ) *
              30,
      size.height * 0.13,
    );

    final Paint blueGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          _neonBlue.withOpacity(
            isDark ? 0.085 : 0.030,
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
      blueGlow,
    );

    final Offset secondCenter =
    Offset(
      size.width * 0.85,
      size.height * 0.80 +
          math.cos(
            progress *
                math.pi *
                2,
          ) *
              25,
    );

    final Paint purpleGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          _neonPurple.withOpacity(
            isDark ? 0.070 : 0.026,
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
      purpleGlow,
    );
  }

  @override
  bool shouldRepaint(
      covariant _TeamNeonPainter oldDelegate,
      ) {
    return oldDelegate.progress !=
        progress;
  }
}