import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../home_screen.dart';
import '../models/pms_models.dart';
import '../services/pms_service.dart';

class PmsDocumentsScreen extends StatefulWidget {
  final int? initialStudentId;

  const PmsDocumentsScreen({super.key, this.initialStudentId});

  @override
  State<PmsDocumentsScreen> createState() => _PmsDocumentsScreenState();
}

class _PmsDocumentsScreenState extends State<PmsDocumentsScreen> {
  PmsStudent? _selectedStudent;
  bool _isLoading = false;
  List<PmsDocument> _documents = [];

  bool get _isDark => HomeScreen.isDark;

  Color get _bg => _isDark ? const Color(0xFF050816) : const Color(0xFFF7F9FC);
  Color get _cardBg => _isDark ? const Color(0xFF0D1326) : Colors.white;
  Color get _primary => _isDark ? const Color(0xFF00E5FF) : const Color(0xFF0B72B9);
  Color get _green => const Color(0xFF10B981);
  Color get _amber => const Color(0xFFF59E0B);
  Color get _textPrimary => _isDark ? Colors.white : const Color(0xFF0F172A);
  Color get _textSecondary => _isDark ? Colors.white70 : const Color(0xFF475569);
  Color get _border => _isDark ? const Color(0xFF25304A) : const Color(0xFFE2E8F0);

  @override
  void initState() {
    super.initState();
    _initStudent();
  }

  void _initStudent() {
    final students = PmsService.instance.students;
    if (students.isNotEmpty) {
      if (widget.initialStudentId != null) {
        _selectedStudent = students.firstWhere(
          (s) => s.id == widget.initialStudentId,
          orElse: () => students.first,
        );
      } else {
        _selectedStudent = students.first;
      }
      _loadDocs();
    }
  }

  Future<void> _loadDocs() async {
    if (_selectedStudent == null) return;
    setState(() => _isLoading = true);
    final details = await PmsService.instance.getStudentDetails(_selectedStudent!.id);
    if (mounted) {
      setState(() {
        if (details?['documents'] is List) {
          _documents = (details!['documents'] as List)
              .map((d) => PmsDocument.fromJson(Map<String, dynamic>.from(d)))
              .toList();
        }
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final students = PmsService.instance.students;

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
          'Document Verification Center',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: _textPrimary),
        ),
      ),
      body: Column(
        children: [
          // Student selector header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: _cardBg,
              border: Border(bottom: BorderSide(color: _border)),
            ),
            child: DropdownButtonFormField<int>(
              value: _selectedStudent?.id,
              dropdownColor: _cardBg,
              style: TextStyle(color: _textPrimary, fontSize: 13),
              decoration: InputDecoration(
                labelText: 'Select Student',
                labelStyle: TextStyle(color: _textSecondary),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              items: students.take(50).map((s) {
                return DropdownMenuItem<int>(
                  value: s.id,
                  child: Text('${s.name} (SR #${s.sheetSr})', maxLines: 1, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedStudent = students.firstWhere((s) => s.id == val);
                  });
                  _loadDocs();
                }
              },
            ),
          ),

          // Documents List
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator(color: _primary))
                : _documents.isEmpty
                    ? Center(
                        child: Text('No documents loaded for this student.', style: TextStyle(color: _textSecondary)),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _documents.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, idx) {
                          final doc = _documents[idx];
                          final hasFile = doc.hasFile;
                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: _cardBg,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: _border),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: hasFile ? _green.withOpacity(0.15) : _amber.withOpacity(0.15),
                                  child: Icon(
                                    hasFile ? Icons.check_circle_rounded : Icons.pending_rounded,
                                    size: 20,
                                    color: hasFile ? _green : _amber,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        doc.title,
                                        style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: _textPrimary),
                                      ),
                                      const SizedBox(height: 3),
                                      if (doc.fileName != null)
                                        Text(
                                          '${doc.fileName} · ${doc.fileSizeFormatted}',
                                          style: TextStyle(fontSize: 11, color: _primary, fontWeight: FontWeight.w600),
                                        )
                                      else
                                        Text('Status: ${doc.status}', style: TextStyle(fontSize: 11, color: _textSecondary)),
                                    ],
                                  ),
                                ),
                                if (hasFile) ...[
                                  IconButton(
                                    tooltip: 'View Document',
                                    icon: Icon(Icons.open_in_new_rounded, size: 20, color: _primary),
                                    onPressed: () {
                                      final url = '${PmsService.instance.baseUrl}/${doc.filePath}';
                                      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
                                    },
                                  ),
                                ],
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    side: BorderSide(color: _primary),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    minimumSize: const Size(60, 32),
                                  ),
                                  onPressed: () => _uploadForDoc(doc.docIndex),
                                  child: Text(
                                    hasFile ? 'Replace' : 'Upload',
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _primary),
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
    );
  }

  Future<void> _uploadForDoc(int docIndex) async {
    if (_selectedStudent == null) return;
    final res = await FilePicker.platform.pickFiles();
    if (res != null && res.files.single.path != null) {
      final success = await PmsService.instance.uploadDocument(
        studentId: _selectedStudent!.id,
        filePath: res.files.single.path!,
        docIndex: docIndex,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(success ? 'Document uploaded successfully!' : 'Upload failed.')),
        );
        _loadDocs();
      }
    }
  }
}
