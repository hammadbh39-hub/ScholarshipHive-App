import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../home_screen.dart';
import '../services/pms_service.dart';

class PmsImportExportScreen extends StatefulWidget {
  const PmsImportExportScreen({super.key});

  @override
  State<PmsImportExportScreen> createState() => _PmsImportExportScreenState();
}

class _PmsImportExportScreenState extends State<PmsImportExportScreen> {
  bool _isProcessing = false;
  String? _statusMessage;
  List<Map<String, String>> _previewRows = [];
  int _duplicateCount = 0;

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _green => const Color(0xFF10B981);
  Color get _amber => const Color(0xFFF59E0B);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  Future<void> _pickAndPreviewCsv() async {
    try {
      final res = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv', 'txt'],
      );

      if (res != null && res.files.single.path != null) {
        setState(() {
          _isProcessing = true;
          _statusMessage = 'Reading file and validating columns...';
          _previewRows.clear();
        });

        final file = File(res.files.single.path!);
        final content = await file.readAsString();
        final lines = content.split(RegExp(r'\r?\n'));

        if (lines.isEmpty) {
          setState(() {
            _isProcessing = false;
            _statusMessage = 'The selected file is empty.';
          });
          return;
        }

        final headers = _splitLine(lines[0]);
        final existingStudents = PmsService.instance.students;
        final existingNames = existingStudents.map((s) => s.name.toLowerCase().trim()).toSet();
        final existingPortals = existingStudents.map((s) => s.portalId.toLowerCase().trim()).where((p) => p.isNotEmpty).toSet();

        final validRows = <Map<String, String>>[];
        var dupes = 0;

        for (var i = 1; i < lines.length; i++) {
          final line = lines[i].trim();
          if (line.isEmpty) continue;
          final cols = _splitLine(line);
          final row = <String, String>{};
          for (var h = 0; h < headers.length; h++) {
            if (h < cols.length) {
              row[headers[h].trim().replaceFirst('\uFEFF', '')] = cols[h].trim();
            }
          }

          final name = (row['name'] ?? row['Student Name'] ?? '').trim();
          final portalId = (row['portal_id'] ?? row['UniverseItaly Portal ID'] ?? '').trim();

          if (name.isEmpty) continue;

          // Check duplicate
          if (existingNames.contains(name.toLowerCase()) || (portalId.isNotEmpty && existingPortals.contains(portalId.toLowerCase()))) {
            dupes++;
          } else {
            validRows.add(row);
          }
        }

        setState(() {
          _isProcessing = false;
          _previewRows = validRows;
          _duplicateCount = dupes;
          _statusMessage = 'Found ${validRows.length} new valid student rows ($dupes duplicates detected & flagged).';
        });
      }
    } catch (e) {
      setState(() {
        _isProcessing = false;
        _statusMessage = 'Error reading file: $e';
      });
    }
  }

  List<String> _splitLine(String line) {
    return line.split(',').map((s) => s.replaceAll('"', '').trim()).toList();
  }

  Future<void> _commitImport() async {
    if (_previewRows.isEmpty) return;

    setState(() {
      _isProcessing = true;
      _statusMessage = 'Uploading and committing new rows to central PMS database...';
    });

    final res = await PmsService.instance.importStudentsCsv(_previewRows);

    setState(() {
      _isProcessing = false;
      if (res['success'] == true) {
        _statusMessage = res['message'] ?? 'Import completed successfully!';
        _previewRows.clear();
      } else {
        _statusMessage = res['error'] ?? 'Import failed. Check network connection.';
      }
    });
  }

  void _exportCsv() {
    final exportUrl = '${PmsService.instance.baseUrl}/admin/export.php';
    launchUrl(Uri.parse(exportUrl), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _cardBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: _textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Excel & CSV Data Sync',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Export Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.download_rounded, color: _primary, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        'Export Central Database to CSV',
                        style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: _textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Download all 250 current student records, stages, officer assignments and payment statuses in standard CSV spreadsheet format.',
                    style: TextStyle(fontSize: 12.5, color: _textSecondary, height: 1.35),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      foregroundColor: _isDark ? const Color(0xFF050816) : Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _exportCsv,
                    icon: const Icon(Icons.file_download_outlined, size: 18),
                    label: const Text('Download Full Student CSV', style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Import Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: _cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.upload_file_rounded, color: _green, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        'Import Student Records (with Duplicate Check)',
                        style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: _textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select a CSV spreadsheet with student records. Our parser verifies required fields and automatically skips existing duplicates before saving.',
                    style: TextStyle(fontSize: 12.5, color: _textSecondary, height: 1.35),
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _green,
                      side: BorderSide(color: _green),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _isProcessing ? null : _pickAndPreviewCsv,
                    icon: const Icon(Icons.file_open_rounded, size: 18),
                    label: const Text('Select CSV File to Import', style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                  if (_statusMessage != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: _primary.withOpacity(0.3)),
                      ),
                      child: Text(
                        _statusMessage!,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _textPrimary),
                      ),
                    ),
                  ],
                  if (_previewRows.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Previewing ${_previewRows.length} Rows',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: _textPrimary),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _green,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: _isProcessing ? null : _commitImport,
                          child: const Text('Commit Import to Database', style: TextStyle(fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
