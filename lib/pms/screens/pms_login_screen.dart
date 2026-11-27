import 'dart:async';
import 'package:flutter/material.dart';
import '../../home_screen.dart';
import '../../theme_controller.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';
import '../services/notification_service.dart';
import 'pms_hub_screen.dart';

class PmsLoginScreen extends StatefulWidget {
  const PmsLoginScreen({super.key});

  @override
  State<PmsLoginScreen> createState() => _PmsLoginScreenState();
}

class _PmsLoginScreenState extends State<PmsLoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String _selectedRole = 'admin'; // 'admin', 'officer', 'student'
  String? _errorMessage;

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _fillDefaultsForRole('admin');
  }

  void _fillDefaultsForRole(String role) {
    setState(() {
      _selectedRole = role;
      _errorMessage = null;
      if (role == 'admin') {
        _usernameController.text = 'admin';
        _passwordController.text = 'Password123!';
      } else if (role == 'officer') {
        _usernameController.text = 'minahil';
        _passwordController.text = 'Password123!';
      } else {
        _usernameController.text = 'sajjad.khan';
        _passwordController.text = 'Password123!';
      }
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      setState(() => _errorMessage = 'Please enter both username and password.');
      return;
    }

    setState(() => _errorMessage = null);

    final success = await PmsService.instance.login(
      username: username,
      password: password,
      portal: _selectedRole,
    );

    if (!mounted) return;

    if (success) {
      unawaited(PmsNotificationService.instance.syncWithBackend());
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const PmsHubScreen()),
      );
    } else {
      setState(() {
        _errorMessage = 'Invalid PMS credentials or connection error. Please verify and try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = PmsService.instance;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: _textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle Theme',
            icon: Icon(
              _isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: _primary,
            ),
            onPressed: () => HomeScreen.toggleTheme(),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo & Header
                  Center(
                    child: Container(
                      width: 76,
                      height: 76,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _primary.withOpacity(0.12),
                        shape: BoxShape.circle,
                        border: Border.all(color: _primary.withOpacity(0.35), width: 2),
                      ),
                      child: Icon(Icons.dashboard_customize_rounded, size: 40, color: _primary),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: Text(
                      'ScholarshipHive PMS',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        color: _textPrimary,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      'Central Processing Management Portal',
                      style: TextStyle(fontSize: 13, color: _textSecondary),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Role selector pills
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: _cardBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _border),
                    ),
                    child: Row(
                      children: [
                        _buildRoleTab('admin', 'Admin', Icons.admin_panel_settings_rounded),
                        _buildRoleTab('officer', 'Officer', Icons.badge_rounded),
                        _buildRoleTab('student', 'Student', Icons.school_rounded),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Card with inputs
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: _cardBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _border),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(_isDark ? 0.3 : 0.05),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_errorMessage != null)
                          Container(
                            padding: const EdgeInsets.all(12),
                            margin: const EdgeInsets.only(bottom: 18),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.red.withOpacity(0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.error_outline_rounded, color: Colors.red, size: 20),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    _errorMessage!,
                                    style: const TextStyle(color: Colors.red, fontSize: 12.5, fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),

                        Text(
                          'Username',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _textPrimary),
                        ),
                        const SizedBox(height: 7),
                        TextField(
                          controller: _usernameController,
                          style: TextStyle(color: _textPrimary),
                          decoration: InputDecoration(
                            hintText: 'Enter username',
                            hintStyle: TextStyle(color: _textSecondary.withOpacity(0.7)),
                            prefixIcon: Icon(Icons.person_outline_rounded, color: _primary),
                            filled: true,
                            fillColor: _isDark ? const Color(0xFF131D38) : const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: _border),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        Text(
                          'Password',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _textPrimary),
                        ),
                        const SizedBox(height: 7),
                        TextField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          style: TextStyle(color: _textPrimary),
                          decoration: InputDecoration(
                            hintText: 'Enter password',
                            hintStyle: TextStyle(color: _textSecondary.withOpacity(0.7)),
                            prefixIcon: Icon(Icons.lock_outline_rounded, color: _primary),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: _textSecondary,
                              ),
                              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                            ),
                            filled: true,
                            fillColor: _isDark ? const Color(0xFF131D38) : const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: _border),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Quick-fill test accounts
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text('Quick fill:', style: TextStyle(fontSize: 11, color: _textSecondary)),
                            _buildQuickChip('Admin', 'admin', 'Password123!', 'admin'),
                            _buildQuickChip('Minahil (BE)', 'minahil', 'Password123!', 'officer'),
                            _buildQuickChip('Nimra (FE)', 'nimra', 'Password123!', 'officer'),
                            _buildQuickChip('Student', 'sajjad.khan', 'Password123!', 'student'),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Login button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: service.isLoading ? null : _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _primary,
                              foregroundColor: _isDark ? const Color(0xFF050816) : Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            child: service.isLoading
                                ? const SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                                  )
                                : const Text(
                                    'Sign In to PMS',
                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                  Center(
                    child: Text(
                      'Connected to Central PMS Server: ${service.baseUrl}',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: _textSecondary.withOpacity(0.7)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleTab(String role, String label, IconData icon) {
    final selected = _selectedRole == role;
    return Expanded(
      child: GestureDetector(
        onTap: () => _fillDefaultsForRole(role),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? _primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected
                    ? (_isDark ? const Color(0xFF050816) : Colors.white)
                    : _textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  color: selected
                      ? (_isDark ? const Color(0xFF050816) : Colors.white)
                      : _textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickChip(String label, String user, String pass, String role) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedRole = role;
          _usernameController.text = user;
          _passwordController.text = pass;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: _primary.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _primary.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _primary),
        ),
      ),
    );
  }
}
