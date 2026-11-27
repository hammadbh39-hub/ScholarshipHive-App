import 'package:flutter/material.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';
import 'pms_student_list_screen.dart';
import 'pms_student_detail_screen.dart';
import 'pms_officer_assignment_screen.dart';
import 'pms_corrections_screen.dart';
import 'pms_import_export_screen.dart';

class PmsDashboardScreen extends StatelessWidget {
  final VoidCallback? onOpenStudents;
  final VoidCallback? onOpenOfficers;
  final VoidCallback? onOpenCorrections;
  final VoidCallback? onOpenWebPortal;

  const PmsDashboardScreen({
    super.key,
    this.onOpenStudents,
    this.onOpenOfficers,
    this.onOpenCorrections,
    this.onOpenWebPortal,
  });

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _purple => const Color(0xFF8B5CF6);
  Color get _green => const Color(0xFF10B981);
  Color get _amber => const Color(0xFFF59E0B);
  Color get _red => const Color(0xFFEF4444);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    final service = PmsService.instance;

    return AnimatedBuilder(
      animation: service,
      builder: (context, _) {
        final user = service.currentUser;
        final stats = service.dashboardStats;
        final pipeline = service.pipelineStages;
        final officers = service.officers;
        final followups = service.dueFollowups;

        return RefreshIndicator(
          color: _primary,
          onRefresh: () => service.syncNow(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Welcome Banner
                _buildHeaderBanner(context, user, service),
                const SizedBox(height: 18),

                // KPI Stat Cards Grid
                _buildStatsGrid(context, stats, user),
                const SizedBox(height: 22),

                // Quick Action Bar
                _buildQuickActions(context),
                const SizedBox(height: 24),

                // Pipeline Progress Section
                _buildPipelineSection(context, pipeline, stats.totalStudents),
                const SizedBox(height: 24),

                // Processing Officers Summary (Admin Only)
                if (user?.isAdmin == true && officers.isNotEmpty) ...[
                  _buildOfficersSection(context, officers),
                  const SizedBox(height: 24),
                ],

                // Follow-ups due section
                if (followups.isNotEmpty) ...[
                  _buildFollowupsSection(context, followups),
                  const SizedBox(height: 24),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderBanner(BuildContext context, PmsUser? user, PmsService service) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _isDark
              ? [const Color(0xFF101E3D), const Color(0xFF1B2A52)]
              : [const Color(0xFF0B72B9), const Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _primary.withOpacity(0.2),
            blurRadius: 16,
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  user?.roleDisplay.toUpperCase() ?? 'STAFF WORKSPACE',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              if (service.isSyncing)
                const Row(
                  children: [
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    ),
                    SizedBox(width: 8),
                    Text('Syncing...', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                )
              else if (service.lastSyncTime != null)
                Text(
                  'Synced ${service.lastSyncTime!.hour.toString().padLeft(2, '0')}:${service.lastSyncTime!.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            user?.isAdmin == true ? 'Processing Team Overview' : 'Welcome back, ${user?.name ?? 'Officer'}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            user?.isAdmin == true
                ? 'Managing admissions, visa filings, document verifications and processing officers in real time.'
                : 'Your assigned students, admission stages, and document verifications.',
            style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, PmsDashboardStats stats, PmsUser? user) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final int crossAxisCount = width > 700 ? 4 : (width > 420 ? 3 : 2);

        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.3,
          children: [
            _buildStatCard(
              title: 'Total Students',
              value: '${stats.totalStudents}',
              subtitle: '${stats.addedThisMonth} this month',
              icon: Icons.people_alt_rounded,
              color: _primary,
              onTap: onOpenStudents,
            ),
            _buildStatCard(
              title: 'In Onboarding',
              value: '${stats.inOnboarding}',
              subtitle: 'Consent/Checklist open',
              icon: Icons.assignment_late_rounded,
              color: _amber,
              onTap: onOpenStudents,
            ),
            _buildStatCard(
              title: 'Offers Received',
              value: '${stats.offersReceived}',
              subtitle: '${stats.totalStudents > 0 ? (stats.offersReceived / stats.totalStudents * 100).toStringAsFixed(0) : 0}% of students',
              icon: Icons.school_rounded,
              color: _green,
              onTap: onOpenStudents,
            ),
            _buildStatCard(
              title: 'Visa Granted',
              value: '${stats.visaGranted}',
              subtitle: '${stats.visaRefused} refused',
              icon: Icons.flight_takeoff_rounded,
              color: _purple,
              onTap: onOpenStudents,
            ),
            _buildStatCard(
              title: 'Follow-ups Due',
              value: '${stats.followupsDue}',
              subtitle: 'Missed meeting dates',
              icon: Icons.notifications_active_rounded,
              color: stats.followupsDue > 0 ? _red : _green,
            ),
            _buildStatCard(
              title: 'Corrections',
              value: '${stats.pendingCorrections}',
              subtitle: 'Pending approval',
              icon: Icons.edit_note_rounded,
              color: const Color(0xFFEC4899),
              onTap: onOpenCorrections,
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isDark ? 0.2 : 0.03),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: _textSecondary,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 16, color: color),
                ),
              ],
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: _textPrimary,
              ),
            ),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: _textSecondary.withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildActionButton(
            context,
            'Search Students',
            Icons.search_rounded,
            _primary,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PmsStudentListScreen(initialFocusSearch: true)),
            ),
          ),
          const SizedBox(width: 8),
          _buildActionButton(
            context,
            'Assign Officers',
            Icons.supervised_user_circle_rounded,
            _purple,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PmsOfficerAssignmentScreen()),
            ),
          ),
          const SizedBox(width: 8),
          _buildActionButton(
            context,
            'Corrections',
            Icons.rule_folder_rounded,
            _amber,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PmsCorrectionsScreen()),
            ),
          ),
          const SizedBox(width: 8),
          _buildActionButton(
            context,
            'Import / Export',
            Icons.import_export_rounded,
            _green,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PmsImportExportScreen()),
            ),
          ),
          if (onOpenWebPortal != null) ...[
            const SizedBox(width: 8),
            _buildActionButton(
              context,
              'Live Web Portal',
              Icons.language_rounded,
              const Color(0xFF0284C7),
              onOpenWebPortal!,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPipelineSection(BuildContext context, List<PmsPipelineStage> stages, int totalStudents) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Admission & Visa Pipeline',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: _textPrimary,
                ),
              ),
              Text(
                '$totalStudents Total Students',
                style: TextStyle(fontSize: 11.5, color: _textSecondary),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (stages.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text('Loading pipeline stages...', style: TextStyle(color: _textSecondary, fontSize: 12)),
              ),
            )
          else
            ...stages.map((stage) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          stage.title,
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _textPrimary),
                        ),
                        Text(
                          '${stage.count} (${stage.percentage}%)',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: totalStudents > 0 ? (stage.count / totalStudents).clamp(0.0, 1.0) : 0,
                        backgroundColor: _border,
                        color: _primary,
                        minHeight: 7,
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildOfficersSection(BuildContext context, List<PmsOfficerSummary> officers) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Processing Officers Workload',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: _textPrimary,
                ),
              ),
              InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PmsOfficerAssignmentScreen()),
                ),
                child: Text(
                  'Manage Assignments →',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: officers.length,
            separatorBuilder: (_, __) => Divider(color: _border, height: 16),
            itemBuilder: (context, idx) {
              final o = officers[idx];
              final isFe = o.department.toLowerCase() == 'frontend';
              return Row(
                children: [
                  CircleAvatar(
                    radius: 17,
                    backgroundColor: isFe ? _amber.withOpacity(0.18) : _primary.withOpacity(0.18),
                    child: Text(
                      o.name.isNotEmpty ? o.name[0].toUpperCase() : 'O',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: isFe ? _amber : _primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          o.name,
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: _textPrimary),
                        ),
                        Text(
                          isFe ? 'Front-End Team' : 'Back-End Team',
                          style: TextStyle(fontSize: 11, color: _textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${o.studentCount} Students',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: _textPrimary),
                      ),
                      Text(
                        '${o.workloadPct}% Workload',
                        style: TextStyle(fontSize: 10.5, color: _textSecondary),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFollowupsSection(BuildContext context, List<PmsFollowupItem> followups) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, size: 18, color: _red),
              const SizedBox(width: 8),
              Text(
                'Follow-ups Due Today or Overdue',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  color: _textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: followups.length,
            separatorBuilder: (_, __) => Divider(color: _border, height: 12),
            itemBuilder: (context, idx) {
              final f = followups[idx];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PmsStudentDetailScreen(studentId: f.studentId),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _red.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          f.date,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _red),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              f.studentName,
                              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: _textPrimary),
                            ),
                            Text(
                              f.action,
                              style: TextStyle(fontSize: 11, color: _textSecondary),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded, size: 12, color: _textSecondary),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
