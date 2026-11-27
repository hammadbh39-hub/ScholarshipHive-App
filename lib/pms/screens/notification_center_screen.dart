import 'package:flutter/material.dart';
import '../models/pms_task_models.dart';
import '../services/pms_service.dart';
import 'student_task_detail_screen.dart';
import '../../home_screen.dart';

/// Permanent In-App Notification Center for ScholarshipHive PMS.
/// Displays notification history, allows marking as read, and deep-links to tasks.
class NotificationCenterScreen extends StatefulWidget {
  const NotificationCenterScreen({super.key});

  @override
  State<NotificationCenterScreen> createState() => _NotificationCenterScreenState();
}

class _NotificationCenterScreenState extends State<NotificationCenterScreen> {
  bool _isLoading = true;

  bool get _isDark => HomeScreen.isDark;
  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0A1929) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF21496E) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  Future<void> _loadNotifications() async {
    setState(() => _isLoading = true);
    await PmsService.instance.fetchNotifications();
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _markAllRead() async {
    await PmsService.instance.markAllNotificationsRead();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All notifications marked as read.')),
      );
    }
  }

  Future<void> _onNotificationTap(PmsNotificationItem item) async {
    if (!item.isRead) {
      await PmsService.instance.markNotificationRead(item.id);
      _loadNotifications();
    }

    final isTaskRelated = item.type.contains('task') || item.type == 'all_completed';
    if (isTaskRelated && item.targetId != null && item.targetId! > 0) {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => StudentTaskDetailScreen(studentTaskId: item.targetId!),
        ),
      ).then((_) => _loadNotifications());
    } else {
      if (!mounted) return;
      _showNotificationDetail(item);
    }
  }

  void _showNotificationDetail(PmsNotificationItem item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _cardBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: _border),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getNotificationColor(item.type).withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(_getNotificationIcon(item.type), color: _getNotificationColor(item.type), size: 22),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                item.title,
                style: TextStyle(color: _textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getNotificationColor(item.type).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item.type.replaceAll('_', ' ').toUpperCase(),
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.bold,
                    color: _getNotificationColor(item.type),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                item.body,
                style: TextStyle(color: _textSecondary, fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 16),
              if (item.createdAt != null)
                Text(
                  'Received: ${item.createdAt!.day}/${item.createdAt!.month}/${item.createdAt!.year} at ${item.createdAt!.hour.toString().padLeft(2, '0')}:${item.createdAt!.minute.toString().padLeft(2, '0')}',
                  style: TextStyle(fontSize: 11, color: _textSecondary.withOpacity(0.7)),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Close', style: TextStyle(color: _primary, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  IconData _getNotificationIcon(String type) {
    final t = type.toLowerCase();
    if (t.contains('visa')) return Icons.flight_takeoff_rounded;
    if (t.contains('offer')) return Icons.school_rounded;
    if (t.contains('enrollment')) return Icons.verified_rounded;
    if (t.contains('document') || t.contains('doc')) return Icons.description_rounded;
    if (t.contains('correction')) return Icons.edit_note_rounded;
    if (t.contains('payment') || t.contains('installment')) return Icons.payments_rounded;
    if (t.contains('officer')) return Icons.person_pin_rounded;
    if (t.contains('deadline') || t.contains('reminder')) return Icons.event_note_rounded;
    if (t.contains('threat') || t.contains('cancel') || t.contains('biometric') || t.contains('urgent')) {
      return Icons.warning_amber_rounded;
    }
    if (t == 'all_completed' || t == 'task_completed') return Icons.emoji_events_rounded;
    if (t.contains('task')) return Icons.assignment_rounded;
    return Icons.notifications_active_rounded;
  }

  Color _getNotificationColor(String type) {
    final t = type.toLowerCase();
    if (t.contains('visa')) return const Color(0xFF0284C7);
    if (t.contains('offer')) return const Color(0xFF8B5CF6);
    if (t.contains('enrollment')) return const Color(0xFF10B981);
    if (t.contains('document') || t.contains('doc')) return const Color(0xFF3B82F6);
    if (t.contains('correction')) return Colors.orangeAccent;
    if (t.contains('payment') || t.contains('installment')) return const Color(0xFF059669);
    if (t.contains('officer')) return const Color(0xFF6366F1);
    if (t.contains('deadline') || t.contains('reminder')) return const Color(0xFFD97706);
    if (t.contains('threat') || t.contains('cancel') || t.contains('biometric') || t.contains('urgent')) {
      return Colors.redAccent;
    }
    if (t == 'all_completed' || t == 'task_completed') return const Color(0xFF10B981);
    return _primary;
  }

  @override
  Widget build(BuildContext context) {
    final notifications = PmsService.instance.notifications;
    final unreadCount = PmsService.instance.unreadNotificationsCount;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        title: Text('Notifications', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: _cardBg,
        elevation: 0.5,
        iconTheme: IconThemeData(color: _textPrimary),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: Text(
                'Mark All Read',
                style: TextStyle(color: _primary, fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: _loadNotifications,
          ),
        ],
      ),
      body: RefreshIndicator(
        color: _primary,
        onRefresh: _loadNotifications,
        child: _isLoading
            ? Center(child: CircularProgressIndicator(color: _primary))
            : notifications.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.notifications_off_outlined, size: 54, color: _textSecondary.withOpacity(0.4)),
                        const SizedBox(height: 12),
                        Text(
                          'No notifications yet.',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _textPrimary),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Task updates and official notices will appear here.',
                          style: TextStyle(fontSize: 13, color: _textSecondary),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: notifications.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = notifications[index];
                      return _buildNotificationCard(item);
                    },
                  ),
      ),
    );
  }

  Widget _buildNotificationCard(PmsNotificationItem item) {
    final icon = _getNotificationIcon(item.type);
    final iconColor = _getNotificationColor(item.type);
    final isTaskRelated = item.type.contains('task') || item.type == 'all_completed';

    return Card(
      color: item.isRead ? _cardBg : _primary.withOpacity(0.06),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(
          color: item.isRead ? _border : _primary.withOpacity(0.3),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => _onNotificationTap(item),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 20, color: iconColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: item.isRead ? FontWeight.w600 : FontWeight.bold,
                              color: _textPrimary,
                            ),
                          ),
                        ),
                        if (!item.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(color: _primary, shape: BoxShape.circle),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.body,
                      style: TextStyle(fontSize: 13, color: _textSecondary, height: 1.3),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.createdAt != null
                              ? '${item.createdAt!.day}/${item.createdAt!.month}/${item.createdAt!.year} ${item.createdAt!.hour.toString().padLeft(2, '0')}:${item.createdAt!.minute.toString().padLeft(2, '0')}'
                              : '',
                          style: TextStyle(fontSize: 11, color: _textSecondary),
                        ),
                        Text(
                          isTaskRelated && item.targetId != null && item.targetId! > 0
                              ? 'Open Task →'
                              : 'View Details →',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
