import 'package:flutter/material.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';
import 'pms_dashboard_screen.dart';
import 'pms_student_list_screen.dart';
import 'pms_officer_assignment_screen.dart';
import 'pms_documents_screen.dart';
import 'pms_corrections_screen.dart';
import 'pms_webview_screen.dart';
import 'pms_login_screen.dart';
import 'notification_center_screen.dart';
import '../services/notification_service.dart';

class PmsHubScreen extends StatefulWidget {
  final int initialTab;

  const PmsHubScreen({super.key, this.initialTab = 0});

  @override
  State<PmsHubScreen> createState() => _PmsHubScreenState();
}

class _PmsHubScreenState extends State<PmsHubScreen> {
  late int _currentIndex;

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
    _currentIndex = widget.initialTab;
  }

  void _onTabSelected(int idx) {
    setState(() => _currentIndex = idx);
  }

  Future<void> _handleLogout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardBg,
        title: Text('Sign Out of PMS?', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.w800)),
        content: Text('Are you sure you want to end your current PMS session?', style: TextStyle(color: _textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel', style: TextStyle(color: _textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sign Out', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await PmsNotificationService.instance.deactivateToken();
      await PmsService.instance.logout();
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const PmsLoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = PmsService.instance;
    final user = service.currentUser;

    // Guard: if not authenticated, redirect to login
    if (!service.isAuthenticated) {
      return const PmsLoginScreen();
    }

    final List<Widget> pages = [
      PmsDashboardScreen(
        onOpenStudents: () => _onTabSelected(1),
        onOpenOfficers: () => _onTabSelected(2),
        onOpenCorrections: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PmsCorrectionsScreen()),
          );
        },
        onOpenWebPortal: () => _onTabSelected(4),
      ),
      const PmsStudentListScreen(),
      const PmsOfficerAssignmentScreen(),
      const PmsDocumentsScreen(),
      const PmsWebViewScreen(),
    ];

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.home_outlined, color: _primary),
          tooltip: 'Back to Home',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: _primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.school_rounded, color: _primary, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ScholarshipHive PMS',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      color: _textPrimary,
                      letterSpacing: -0.2,
                    ),
                  ),
                  Text(
                    user != null ? '${user.name} (${user.roleDisplay})' : 'Portal',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 10.5, color: _textSecondary, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          // Notification Bell with live unread badge
          ListenableBuilder(
            listenable: service,
            builder: (context, _) {
              final unread = service.unreadNotificationsCount;
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    tooltip: 'Notifications',
                    icon: Icon(Icons.notifications_outlined, color: _primary),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const NotificationCenterScreen()),
                      );
                    },
                  ),
                  if (unread > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                        child: Text(
                          unread > 99 ? '99+' : '$unread',
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          // Sync indicator
          IconButton(
            tooltip: service.isSyncing ? 'Syncing...' : 'Sync Central Data',
            icon: service.isSyncing
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: _primary),
                  )
                : Icon(Icons.sync_rounded, color: _primary),
            onPressed: () => service.syncNow(),
          ),
          IconButton(
            tooltip: 'Toggle Theme',
            icon: Icon(
              _isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: _textPrimary,
            ),
            onPressed: () => HomeScreen.toggleTheme(),
          ),
          IconButton(
            tooltip: 'Sign Out',
            icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            onPressed: () => _handleLogout(context),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: _cardBg,
          border: Border(top: BorderSide(color: _border)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isDark ? 0.3 : 0.04),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabSelected,
          backgroundColor: _cardBg,
          selectedItemColor: _primary,
          unselectedItemColor: _textSecondary,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 10.5),
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_alt_rounded),
              label: 'Students',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_ind_rounded),
              label: 'Officers',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.folder_shared_rounded),
              label: 'Documents',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.language_rounded),
              label: 'Live Web',
            ),
          ],
        ),
      ),
    );
  }
}
