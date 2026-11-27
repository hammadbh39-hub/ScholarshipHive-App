import 'package:flutter/material.dart';
import '../models/pms_task_models.dart';
import '../services/pms_service.dart';
import 'student_task_detail_screen.dart';
import 'notification_center_screen.dart';
import '../../home_screen.dart';

/// Student "My Tasks" screen in the ScholarshipHive mobile application.
/// Displays all processing tasks assigned to the authenticated student,
/// progress metrics, priority indicators, and biometric requirements.
class StudentTasksScreen extends StatefulWidget {
  final int? studentId;

  const StudentTasksScreen({super.key, this.studentId});

  @override
  State<StudentTasksScreen> createState() => _StudentTasksScreenState();
}

class _StudentTasksScreenState extends State<StudentTasksScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = true;
  String _selectedStatus = 'all';

  bool get _isDark => HomeScreen.isDark;
  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0A1929) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF21496E) : const Color(0xFFE2E8F0);

  final List<String> _tabs = [
    'All',
    'Pending',
    'In Progress',
    'Under Review',
    'Completed',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_onTabChanged);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final tabName = _tabs[_tabController.index];
    setState(() {
      if (tabName == 'All') {
        _selectedStatus = 'all';
      } else if (tabName == 'Under Review') {
        _selectedStatus = 'Under Review';
      } else {
        _selectedStatus = tabName;
      }
    });
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    await Future.wait([
      PmsService.instance.fetchMyTasks(
        status: _selectedStatus == 'all' ? null : _selectedStatus,
        studentId: widget.studentId,
      ),
      PmsService.instance.fetchStudentProgress(widget.studentId),
      PmsService.instance.fetchNotifications(),
    ]);
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final tasks = PmsService.instance.myTasks;
    final progress = PmsService.instance.myProgress;
    final unreadNotifs = PmsService.instance.unreadNotificationsCount;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        title: Text('My Tasks', style: TextStyle(color: _textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: _cardBg,
        elevation: 0.5,
        iconTheme: IconThemeData(color: _textPrimary),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none),
                tooltip: 'Notification Center',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NotificationCenterScreen()),
                  ).then((_) => _loadData());
                },
              ),
              if (unreadNotifs > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      unreadNotifs > 9 ? '9+' : '$unreadNotifs',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: _loadData,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: _primary,
          unselectedLabelColor: _textSecondary,
          indicatorColor: _primary,
          indicatorWeight: 3,
          tabs: _tabs.map((t) => Tab(text: t)).toList(),
        ),
      ),
      body: RefreshIndicator(
        color: _primary,
        onRefresh: _loadData,
        child: _isLoading
            ? Center(child: CircularProgressIndicator(color: _primary))
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Progress Dashboard Overview Card
                  _buildProgressCard(progress),
                  const SizedBox(height: 16),

                  // Tasks List Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Assigned Tasks (${tasks.length})',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _textPrimary),
                      ),
                      Text(
                        _selectedStatus == 'all' ? 'Showing All' : 'Filter: $_selectedStatus',
                        style: TextStyle(fontSize: 12, color: _textSecondary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Tasks List
                  if (tasks.isEmpty)
                    _buildEmptyState()
                  else
                    ...tasks.map((task) => _buildTaskCard(task)),
                ],
              ),
      ),
    );
  }

  Widget _buildProgressCard(PmsStudentProgress progress) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Processing Progress', style: TextStyle(fontSize: 13, color: _textSecondary)),
                  const SizedBox(height: 2),
                  Text(
                    progress.isFullyCompleted ? 'All Tasks Completed!' : 'Active Workflow',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: progress.isFullyCompleted ? const Color(0xFF10B981) : _textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: progress.isFullyCompleted
                      ? const Color(0xFF10B981).withOpacity(0.12)
                      : _primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${progress.completionPct}%',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: progress.isFullyCompleted ? const Color(0xFF10B981) : _primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Visual Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress.totalTasks > 0 ? (progress.completionPct / 100.0) : 0,
              minHeight: 10,
              backgroundColor: _isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
              valueColor: AlwaysStoppedAnimation<Color>(
                progress.isFullyCompleted ? const Color(0xFF10B981) : _primary,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Detailed Metrics Grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetricItem('Total', '${progress.totalTasks}', _textPrimary),
              _buildMetricItem('Done', '${progress.completedTasks}', const Color(0xFF10B981)),
              _buildMetricItem('Review', '${progress.underReviewTasks}', const Color(0xFFF59E0B)),
              _buildMetricItem('Pending', '${progress.pendingTasks}', const Color(0xFF8B5CF6)),
              _buildMetricItem('Biometric', '${progress.biometricVerified}', const Color(0xFF14B8A6)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 11, color: _textSecondary)),
      ],
    );
  }

  Widget _buildTaskCard(PmsStudentTask task) {
    Color statusColor;
    if (task.isCompleted) {
      statusColor = const Color(0xFF10B981);
    } else if (task.isUnderReview) {
      statusColor = const Color(0xFFF59E0B);
    } else if (task.isCorrectionRequired) {
      statusColor = Colors.redAccent;
    } else {
      statusColor = _primary;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: _cardBg,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: _border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StudentTaskDetailScreen(studentTaskId: task.id),
            ),
          ).then((_) => _loadData());
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: task.priority == 'High'
                          ? Colors.red.withOpacity(0.12)
                          : (task.priority == 'Normal' ? _primary.withOpacity(0.12) : Colors.grey.withOpacity(0.12)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      task.priority,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: task.priority == 'High' ? Colors.red : (task.priority == 'Normal' ? _primary : Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (task.requiresBiometric)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: task.isBiometricVerified ? const Color(0xFF10B981).withOpacity(0.12) : Colors.amber.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.fingerprint,
                            size: 13,
                            color: task.isBiometricVerified ? const Color(0xFF10B981) : Colors.amber[800],
                          ),
                          const SizedBox(width: 3),
                          Text(
                            task.isBiometricVerified ? 'Verified' : 'Biometric Req.',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: task.isBiometricVerified ? const Color(0xFF10B981) : Colors.amber[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      task.status,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: statusColor),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                task.title,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: _textPrimary),
              ),
              if (task.description.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  task.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, color: _textSecondary),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    task.deadline != null
                        ? 'Due: ${task.deadline!.day}/${task.deadline!.month}/${task.deadline!.year}'
                        : 'No deadline',
                    style: TextStyle(
                      fontSize: 12,
                      color: task.isOverdue ? Colors.redAccent : _textSecondary,
                      fontWeight: task.isOverdue ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    'Details →',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: _primary),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(32),
      alignment: Alignment.center,
      child: Column(
        children: [
          Icon(Icons.assignment_turned_in_outlined, size: 48, color: _textSecondary.withOpacity(0.4)),
          const SizedBox(height: 12),
          Text(
            'No tasks found for this filter.',
            style: TextStyle(fontSize: 14, color: _textSecondary),
          ),
        ],
      ),
    );
  }
}
