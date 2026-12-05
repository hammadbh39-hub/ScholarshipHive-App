import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pms_models.dart';
import '../models/pms_task_models.dart';

/// Central PMS Service managing authentication, data synchronization,
/// REST API communication and fallback web session bridging for ScholarshipHive.
class PmsService extends ChangeNotifier {
  static final PmsService _instance = PmsService._internal();
  factory PmsService() => _instance;
  static PmsService get instance => _instance;

  PmsService._internal() {
    _initSession();
  }

  // Default production PMS host
  static const String defaultBaseUrl = 'https://scholarshiphivepms.up.railway.app';
  String _baseUrl = defaultBaseUrl;

  String get baseUrl => _baseUrl;

  void setBaseUrl(String url) {
    _baseUrl = url.trim().replaceAll(RegExp(r'/+$'), '');
    notifyListeners();
  }

  // Session keys (tokens/cookies stored in FlutterSecureStorage; legacy SharedPreferences keys migrated & removed)
  static const String _prefTokenKey = 'pms_auth_token_v1';
  static const String _prefCookieKey = 'pms_session_cookie_v1';
  static const String _prefUserKey = 'pms_user_cache_v1';
  static const String _prefBaseUrlKey = 'pms_base_url_v1';

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  PmsUser? _currentUser;
  String? _authToken;
  String? _sessionCookie;
  bool _isLoading = false;
  bool _isSyncing = false;
  DateTime? _lastSyncTime;

  PmsUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;
  bool get isSyncing => _isSyncing;
  DateTime? get lastSyncTime => _lastSyncTime;
  String? get sessionCookie => _sessionCookie;
  String? get authToken => _authToken;

  // Cached data
  PmsDashboardStats _dashboardStats = PmsDashboardStats();
  List<PmsPipelineStage> _pipelineStages = [];
  List<PmsOfficerSummary> _officers = [];
  List<PmsFollowupItem> _dueFollowups = [];
  List<PmsStudent> _studentsCache = [];
  List<PmsCorrectionRequest> _correctionsCache = [];

  PmsDashboardStats get dashboardStats => _dashboardStats;
  List<PmsPipelineStage> get pipelineStages => _pipelineStages;
  List<PmsOfficerSummary> get officers => _officers;
  List<PmsFollowupItem> get dueFollowups => _dueFollowups;
  List<PmsStudent> get students => _studentsCache;
  List<PmsCorrectionRequest> get corrections => _correctionsCache;

  // Task & Notification State
  List<PmsStudentTask> _myTasksCache = [];
  PmsStudentProgress _myProgress = const PmsStudentProgress();
  List<PmsNotificationItem> _notificationsCache = [];
  int _unreadNotificationsCount = 0;

  List<PmsStudentTask> get myTasks => _myTasksCache;
  PmsStudentProgress get myProgress => _myProgress;
  List<PmsNotificationItem> get notifications => _notificationsCache;
  int get unreadNotificationsCount => _unreadNotificationsCount;

  Timer? _autoSyncTimer;

  // ======================================================================
  // INITIALIZATION & SESSION RESTORATION
  // ======================================================================

  Future<String?> _readSecureValue(String key) async {
    try {
      return await _secureStorage.read(key: key);
    } catch (e) {
      debugPrint('[PmsService] Secure storage read error ($key): $e');
      return null;
    }
  }

  Future<bool> _writeSecureValue(String key, String value) async {
    try {
      await _secureStorage.write(key: key, value: value);
      return true;
    } catch (e) {
      debugPrint('[PmsService] Secure storage write error ($key): $e');
      return false;
    }
  }

  Future<void> _deleteSecureValue(String key) async {
    try {
      await _secureStorage.delete(key: key);
    } catch (e) {
      debugPrint('[PmsService] Secure storage delete error ($key): $e');
    }
  }

  Future<void> _initSession() => restoreSession();

  @visibleForTesting
  Future<void> restoreSession({bool triggerSync = true}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _authToken = await _readSecureValue(_prefTokenKey);
      _sessionCookie = await _readSecureValue(_prefCookieKey);

      final customUrl = prefs.getString(_prefBaseUrlKey);
      if (customUrl != null && customUrl.isNotEmpty) {
        _baseUrl = customUrl;
      }

      Map<String, dynamic>? decodedUser;
      final rawUser = prefs.getString(_prefUserKey);
      if (rawUser != null && rawUser.isNotEmpty) {
        final decoded = jsonDecode(rawUser);
        if (decoded is Map<String, dynamic>) {
          decodedUser = Map<String, dynamic>.from(decoded);
        }
      }

      // Safely migrate any legacy plaintext tokens/cookies from SharedPreferences into FlutterSecureStorage.
      // Never delete legacy values unless the secure storage write succeeds.
      bool canStripUserToken = true;
      bool canStripUserCookie = true;

      final legacyToken = prefs.getString(_prefTokenKey);
      final legacyUserToken = decodedUser?['token']?.toString();
      if (_authToken == null || _authToken!.isEmpty) {
        final fromLegacyKey = legacyToken != null && legacyToken.isNotEmpty;
        final candidateToken = fromLegacyKey
            ? legacyToken
            : (legacyUserToken != null && legacyUserToken.isNotEmpty ? legacyUserToken : null);
        if (candidateToken != null) {
          _authToken = candidateToken;
          final migrated = await _writeSecureValue(_prefTokenKey, candidateToken);
          if (migrated) {
            if (legacyToken != null) await prefs.remove(_prefTokenKey);
          } else {
            canStripUserToken = false;
          }
        }
      } else if (legacyToken != null) {
        await prefs.remove(_prefTokenKey);
      }

      final legacyCookie = prefs.getString(_prefCookieKey);
      final legacyUserCookie = decodedUser?['session_id']?.toString();
      if (_sessionCookie == null || _sessionCookie!.isEmpty) {
        final fromLegacyKey = legacyCookie != null && legacyCookie.isNotEmpty;
        final candidateCookie = fromLegacyKey
            ? legacyCookie
            : (legacyUserCookie != null && legacyUserCookie.isNotEmpty ? legacyUserCookie : null);
        if (candidateCookie != null) {
          _sessionCookie = candidateCookie;
          final migrated = await _writeSecureValue(_prefCookieKey, candidateCookie);
          if (migrated) {
            if (legacyCookie != null) await prefs.remove(_prefCookieKey);
          } else {
            canStripUserCookie = false;
          }
        }
      } else if (legacyCookie != null) {
        await prefs.remove(_prefCookieKey);
      }

      if (decodedUser != null) {
        final stripToken = canStripUserToken && decodedUser.containsKey('token');
        final stripCookie = canStripUserCookie && decodedUser.containsKey('session_id');
        if (stripToken || stripCookie) {
          final sanitized = Map<String, dynamic>.from(decodedUser);
          if (stripToken) sanitized.remove('token');
          if (stripCookie) sanitized.remove('session_id');
          await prefs.setString(_prefUserKey, jsonEncode(sanitized));
        }

        _currentUser = PmsUser.fromJson(decodedUser);
        notifyListeners();
        if (triggerSync) {
          // Trigger initial background sync
          syncNow();
          _startAutoSync();
        }
      }
    } catch (e) {
      debugPrint('[PmsService] Error restoring session: $e');
    }
  }

  void _startAutoSync() {
    _autoSyncTimer?.cancel();
    // Auto sync every 45 seconds when logged in
    _autoSyncTimer = Timer.periodic(const Duration(seconds: 45), (_) {
      if (isAuthenticated && !_isSyncing) {
        syncNow();
      }
    });
  }

  void _stopAutoSync() {
    _autoSyncTimer?.cancel();
    _autoSyncTimer = null;
  }

  Map<String, String> _buildHeaders({bool isJson = true}) {
    final headers = <String, String>{};
    if (isJson) {
      headers['Content-Type'] = 'application/json';
      headers['Accept'] = 'application/json';
    }
    if (_authToken != null && _authToken!.isNotEmpty) {
      headers['Authorization'] = 'Bearer $_authToken';
      headers['X-Pms-Token'] = _authToken!;
    }
    if (_sessionCookie != null && _sessionCookie!.isNotEmpty) {
      headers['Cookie'] = _sessionCookie!;
    }
    return headers;
  }

  void _extractCookies(http.Response response) {
    final rawCookie = response.headers['set-cookie'];
    if (rawCookie != null && rawCookie.isNotEmpty) {
      // Look for PTPSESSID_TRAINING or PHPSESSID
      final match = RegExp(r'(PTPSESSID[a-zA-Z0-9_]*|PHPSESSID)=([^;]+)').firstMatch(rawCookie);
      if (match != null) {
        _sessionCookie = '${match.group(1)}=${match.group(2)}';
        unawaited(_writeSecureValue(_prefCookieKey, _sessionCookie!));
      }
    }
  }

  // ======================================================================
  // AUTHENTICATION
  // ======================================================================

  /// Login to PMS with username & password.
  /// Dual-mode: tries REST API, falls back to direct portal web login if needed.
  Future<bool> login({
    required String username,
    required String password,
    String? portal, // 'admin', 'officer', 'student'
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final cleanUser = username.trim().toLowerCase();
      final cleanPass = password.trim();

      // Step 1: Try REST API POST /api/auth/login
      final apiUrl = Uri.parse('$_baseUrl/api/auth/login');
      try {
        final res = await http.post(
          apiUrl,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'username': cleanUser,
            'password': cleanPass,
            'portal': portal ?? '',
          }),
        ).timeout(const Duration(seconds: 10));

        _extractCookies(res);

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          if (data['success'] == true && data['user'] != null) {
            final userJson = Map<String, dynamic>.from(data['user'] as Map);
            _authToken = data['token']?.toString();
            _currentUser = PmsUser.fromJson(userJson);
            await _persistSession();
            _isLoading = false;
            notifyListeners();
            syncNow();
            _startAutoSync();
            return true;
          }
        }
      } catch (e) {
        debugPrint('[PmsService] REST API login failed or not available yet: $e. Falling back to portal web login.');
      }

      // Step 2: Fallback Web Session Authentication
      // (Directly logs into https://scholarshiphivepms.up.railway.app with session cookies)
      final targetRole = (portal != null && portal.trim().isNotEmpty)
          ? portal.trim().toLowerCase()
          : 'student';
      final loginPath = targetRole == 'admin'
          ? '/admin/login.php'
          : (targetRole == 'student' ? '/student/login.php' : '/officer/login.php');

      final getRes = await http.get(Uri.parse('$_baseUrl$loginPath'));
      _extractCookies(getRes);

      // Extract CSRF token from HTML
      final csrfMatch = RegExp(r'name="_csrf"\s+value="([^"]+)"').firstMatch(getRes.body);
      final csrf = csrfMatch?.group(1) ?? '';

      final postRes = await http.post(
        Uri.parse('$_baseUrl$loginPath'),
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Cookie': ?_sessionCookie,
        },
        body: {
          if (csrf.isNotEmpty) '_csrf': csrf,
          'username': cleanUser,
          'password': cleanPass,
        },
      ).timeout(const Duration(seconds: 12));

      _extractCookies(postRes);

      // Check if logged in (status 302 or dashboard accessible)
      if (postRes.statusCode == 302 || postRes.statusCode == 200) {
        final testUrl = targetRole == 'admin'
            ? '$_baseUrl/admin/index.php'
            : (targetRole == 'student' ? '$_baseUrl/student/index.php' : '$_baseUrl/officer/index.php');

        final dashRes = await http.get(
          Uri.parse(testUrl),
          headers: _buildHeaders(isJson: false),
        );

        if (dashRes.statusCode == 200 && !dashRes.body.contains('Sign in to continue') && !dashRes.body.contains('name="username"')) {
          _currentUser = await _fetchAuthenticatedProfile() ??
              buildFallbackUser(username: cleanUser, role: targetRole);
          await _persistSession();
          _isLoading = false;
          notifyListeners();
          syncNow();
          _startAutoSync();
          return true;
        }
      }

      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      debugPrint('[PmsService] Login exception: $e');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<PmsUser?> _fetchAuthenticatedProfile() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/api/auth/me'),
        headers: _buildHeaders(),
      ).timeout(const Duration(seconds: 6));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data is Map<String, dynamic>) {
          final rawUser = data['user'] is Map
              ? Map<String, dynamic>.from(data['user'] as Map)
              : (data['id'] != null ? data : null);
          if (rawUser != null) {
            return PmsUser.fromJson(rawUser);
          }
        }
      }
    } catch (e) {
      debugPrint('[PmsService] Profile fetch fallback skipped: $e');
    }
    return null;
  }

  /// Builds a minimal session user when web-session login succeeds without
  /// a JSON profile endpoint, without assuming hardcoded staff IDs or departments.
  @visibleForTesting
  PmsUser buildFallbackUser({required String username, required String role}) {
    final cleanUser = username.trim().toLowerCase();
    final displayName = cleanUser.isEmpty
        ? 'User'
        : cleanUser[0].toUpperCase() + cleanUser.substring(1);
    return PmsUser(
      id: 0,
      name: displayName,
      username: cleanUser,
      role: role.trim().toLowerCase(),
      department: '',
    );
  }

  Future<void> _persistSession() async {
    final prefs = await SharedPreferences.getInstance();
    if (_authToken != null && _authToken!.isNotEmpty) {
      final saved = await _writeSecureValue(_prefTokenKey, _authToken!);
      if (saved) await prefs.remove(_prefTokenKey);
    }
    if (_sessionCookie != null && _sessionCookie!.isNotEmpty) {
      final saved = await _writeSecureValue(_prefCookieKey, _sessionCookie!);
      if (saved) await prefs.remove(_prefCookieKey);
    }
    if (_currentUser != null) {
      final sanitizedUser = Map<String, dynamic>.from(_currentUser!.toJson())
        ..remove('token')
        ..remove('session_id');
      await prefs.setString(_prefUserKey, jsonEncode(sanitizedUser));
    }
  }

  /// Sign out
  Future<void> logout({bool skipRemote = false}) async {
    try {
      if (!skipRemote && isAuthenticated) {
        await http.post(
          Uri.parse('$_baseUrl/api/auth/logout'),
          headers: _buildHeaders(),
        ).timeout(const Duration(seconds: 5));
      }
    } catch (_) {}

    _currentUser = null;
    _authToken = null;
    _sessionCookie = null;
    _stopAutoSync();

    await _deleteSecureValue(_prefTokenKey);
    await _deleteSecureValue(_prefCookieKey);

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefTokenKey);
    await prefs.remove(_prefCookieKey);
    await prefs.remove(_prefUserKey);

    notifyListeners();
  }

  // ======================================================================
  // DATA SYNCHRONIZATION ENGINE
  // ======================================================================

  /// Main sync method called by user or background timer.
  Future<void> syncNow() async {
    if (_isSyncing) return;
    _isSyncing = true;
    notifyListeners();

    try {
      await Future.wait([
        fetchDashboardStats(),
        fetchStudents(),
        fetchCorrections(),
      ]);
      _lastSyncTime = DateTime.now();
    } catch (e) {
      debugPrint('[PmsService] syncNow error: $e');
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  /// Fetch Dashboard stats and officer summaries
  Future<void> fetchDashboardStats() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/api/dashboard'),
        headers: _buildHeaders(),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['success'] == true) {
          if (data['stats'] != null) {
            _dashboardStats = PmsDashboardStats.fromJson(Map<String, dynamic>.from(data['stats']));
          }
          if (data['pipeline'] is List) {
            _pipelineStages = (data['pipeline'] as List)
                .map((x) => PmsPipelineStage.fromJson(Map<String, dynamic>.from(x)))
                .toList();
          }
          if (data['officers'] is List) {
            _officers = (data['officers'] as List)
                .map((x) => PmsOfficerSummary.fromJson(Map<String, dynamic>.from(x)))
                .toList();
          }
          if (data['followups_due_list'] is List) {
            _dueFollowups = (data['followups_due_list'] as List)
                .map((x) => PmsFollowupItem.fromJson(Map<String, dynamic>.from(x)))
                .toList();
          }
          notifyListeners();
          return;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] API Dashboard fetch error: $e');
    }

    // Fallback: Compute dashboard stats locally from loaded students
    _computeLocalDashboardStats();
  }

  void _computeLocalDashboardStats() {
    if (_studentsCache.isEmpty) return;
    final total = _studentsCache.length;
    final onb = _studentsCache.where((s) => s.consent != 'Yes' || s.docsChecklist != 'Yes').length;
    final offers = _studentsCache.where((s) => s.offer == 'Yes').length;
    final granted = _studentsCache.where((s) => s.visa == 'Granted').length;
    final refused = _studentsCache.where((s) => s.visa == 'Refused').length;

    _dashboardStats = PmsDashboardStats(
      totalStudents: total,
      inOnboarding: onb,
      offersReceived: offers,
      visaGranted: granted,
      visaRefused: refused,
      followupsDue: _dueFollowups.length,
      pendingCorrections: _correctionsCache.where((c) => c.isPending).length,
    );
    notifyListeners();
  }

  /// Fetch all students (with search, filter, and pagination)
  Future<List<PmsStudent>> fetchStudents({
    String query = '',
    String officer = '',
    String stage = '',
    String refund = '',
    int page = 1,
    int perPage = 100,
  }) async {
    try {
      final qParams = <String, String>{
        if (query.isNotEmpty) 'q': query,
        if (officer.isNotEmpty) 'officer': officer,
        if (stage.isNotEmpty) 'stage': stage,
        if (refund.isNotEmpty) 'refund': refund,
        'page': page.toString(),
        'per_page': perPage.toString(),
      };

      final uri = Uri.parse('$_baseUrl/api/students').replace(queryParameters: qParams);
      final res = await http.get(uri, headers: _buildHeaders()).timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['success'] == true && data['students'] is List) {
          final list = (data['students'] as List)
              .map((s) => PmsStudent.fromJson(Map<String, dynamic>.from(s)))
              .toList();

          if (query.isEmpty && officer.isEmpty && stage.isEmpty && page == 1) {
            _studentsCache = list;
          }
          notifyListeners();
          return list;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] API fetchStudents error: $e');
    }

    // Fallback: Fetch directly from live /admin/export.php or CSV export
    return await _fetchStudentsFromLiveExport(query: query);
  }

  /// Fallback that retrieves the live CSV export from https://scholarshiphivepms.up.railway.app/admin/export.php
  Future<List<PmsStudent>> _fetchStudentsFromLiveExport({String query = ''}) async {
    try {
      final csvUrl = Uri.parse('$_baseUrl/admin/export.php');
      final res = await http.get(
        csvUrl,
        headers: _buildHeaders(isJson: false),
      ).timeout(const Duration(seconds: 12));

      if (res.statusCode == 200 && res.body.isNotEmpty) {
        final parsed = _parseStudentCsv(res.body);
        if (parsed.isNotEmpty) {
          _studentsCache = parsed;
          _computeLocalDashboardStats();
          notifyListeners();

          if (query.isNotEmpty) {
            final q = query.toLowerCase();
            return parsed.where((s) =>
                s.name.toLowerCase().contains(q) ||
                s.portalId.toLowerCase().contains(q) ||
                s.counselor.toLowerCase().contains(q) ||
                s.email.toLowerCase().contains(q)
            ).toList();
          }
          return parsed;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] Fallback CSV fetch failed: $e');
    }
    return _studentsCache;
  }

  List<PmsStudent> _parseStudentCsv(String csvText) {
    final lines = csvText.split('\n');
    if (lines.length < 2) return [];

    final headers = _splitCsvLine(lines[0]);
    final list = <PmsStudent>[];

    for (var i = 1; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.isEmpty) continue;
      final cols = _splitCsvLine(line);
      final map = <String, String>{};
      for (var h = 0; h < headers.length; h++) {
        if (h < cols.length) {
          var val = cols[h].trim();
          if (val.startsWith("'")) val = val.substring(1);
          map[headers[h].trim().replaceFirst('\uFEFF', '')] = val;
        }
      }

      final studentId = int.tryParse(map['id'] ?? '') ?? i;
      final studentName = map['name'] ?? map['Student Name'] ?? 'Student #$studentId';

      list.add(PmsStudent(
        id: studentId,
        sheetSr: int.tryParse(map['sheet_sr'] ?? '') ?? studentId,
        name: studentName,
        counselor: map['counselor'] ?? '',
        branch: map['branch'] ?? '',
        intake: map['intake'] ?? '',
        refund: map['refund'] ?? '',
        email: map['email'] ?? '',
        portalId: map['portal_id'] ?? '',
        officerName: map['officer_name'] ?? 'Unassigned',
        frontendOfficerName: map['frontend_officer_name'] ?? 'Unassigned',
        offer: map['offer'] ?? 'No',
        enrollment: map['enrollment'] ?? 'No',
        visa: map['visa'] ?? 'Pending',
        remarks: map['remarks'] ?? '',
        shortlisting: map['shortlisting'] ?? '',
        consent: map['consent'] ?? '',
        docsChecklist: map['docs_checklist'] ?? '',
      ));
    }
    return list;
  }

  List<String> _splitCsvLine(String line) {
    final result = <String>[];
    var current = StringBuffer();
    var insideQuotes = false;

    for (var i = 0; i < line.length; i++) {
      final char = line[i];
      if (char == '"') {
        insideQuotes = !insideQuotes;
      } else if (char == ',' && !insideQuotes) {
        result.add(current.toString());
        current.clear();
      } else {
        current.write(char);
      }
    }
    result.add(current.toString());
    return result;
  }

  /// Get student details by ID
  Future<Map<String, dynamic>?> getStudentDetails(int id) async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/api/students/$id'),
        headers: _buildHeaders(),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['success'] == true) {
          return Map<String, dynamic>.from(data);
        }
      }
    } catch (e) {
      debugPrint('[PmsService] getStudentDetails API error: $e');
    }

    // Fallback: Return from local cache
    final local = _studentsCache.firstWhere((s) => s.id == id, orElse: () => PmsStudent(id: id, name: 'Student'));
    return {
      'student': local.toJson(),
      'documents': <Map<String, dynamic>>[],
      'custom_documents': <Map<String, dynamic>>[],
    };
  }

  /// Update student profile or fields
  Future<bool> updateStudent(int id, Map<String, dynamic> updates) async {
    try {
      final res = await http.put(
        Uri.parse('$_baseUrl/api/students/$id'),
        headers: _buildHeaders(),
        body: jsonEncode(updates),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        syncNow();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] updateStudent API error: $e');
    }

    // Fallback: Optimistically update local cache
    final idx = _studentsCache.indexWhere((s) => s.id == id);
    if (idx != -1) {
      final old = _studentsCache[idx];
      _studentsCache[idx] = PmsStudent(
        id: old.id,
        sheetSr: old.sheetSr,
        name: updates['name']?.toString() ?? old.name,
        counselor: updates['counselor']?.toString() ?? old.counselor,
        branch: updates['branch']?.toString() ?? old.branch,
        intake: updates['intake']?.toString() ?? old.intake,
        refund: updates['refund']?.toString() ?? old.refund,
        email: updates['email']?.toString() ?? old.email,
        portalId: updates['portal_id']?.toString() ?? old.portalId,
        officerId: updates['officer_id'] ?? old.officerId,
        officerName: old.officerName,
        frontendOfficerId: updates['frontend_officer_id'] ?? old.frontendOfficerId,
        frontendOfficerName: updates['frontend_officer_name']?.toString() ?? old.frontendOfficerName,
        offer: updates['offer']?.toString() ?? old.offer,
        enrollment: updates['enrollment']?.toString() ?? old.enrollment,
        visa: updates['visa']?.toString() ?? old.visa,
        remarks: updates['remarks']?.toString() ?? old.remarks,
        shortlisting: updates['shortlisting']?.toString() ?? old.shortlisting,
        consent: updates['consent']?.toString() ?? old.consent,
        docsChecklist: updates['docs_checklist']?.toString() ?? old.docsChecklist,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  /// Assign officer to a student
  Future<bool> assignOfficer({
    required int studentId,
    int? backendOfficerId,
    int? frontendOfficerId,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/api/assignments'),
        headers: _buildHeaders(),
        body: jsonEncode({
          'student_id': studentId,
          'officer_id': backendOfficerId,
          'frontend_officer_id': frontendOfficerId,
        }),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        syncNow();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] assignOfficer error: $e');
    }
    return false;
  }

  // ======================================================================
  // CORRECTIONS
  // ======================================================================

  Future<List<PmsCorrectionRequest>> fetchCorrections() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/api/corrections'),
        headers: _buildHeaders(),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['success'] == true && data['corrections'] is List) {
          _correctionsCache = (data['corrections'] as List)
              .map((c) => PmsCorrectionRequest.fromJson(Map<String, dynamic>.from(c)))
              .toList();
          notifyListeners();
          return _correctionsCache;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] fetchCorrections error: $e');
    }
    return _correctionsCache;
  }

  Future<bool> submitCorrection({
    required int studentId,
    required String fieldName,
    required String newValue,
    required String reason,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/api/corrections'),
        headers: _buildHeaders(),
        body: jsonEncode({
          'student_id': studentId,
          'field_name': fieldName,
          'new_value': newValue,
          'reason': reason,
        }),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        fetchCorrections();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] submitCorrection error: $e');
    }

    // Optimistic offline queue
    _correctionsCache.insert(
      0,
      PmsCorrectionRequest(
        id: DateTime.now().millisecondsSinceEpoch,
        studentId: studentId,
        studentName: _studentsCache.firstWhere((s) => s.id == studentId, orElse: () => PmsStudent(id: studentId, name: 'Student')).name,
        requestedBy: _currentUser?.id ?? 0,
        requestedByName: _currentUser?.name ?? 'User',
        fieldName: fieldName,
        newValue: newValue,
        reason: reason,
        status: 'pending',
        createdAt: DateTime.now().toIso8601String().substring(0, 19).replaceAll('T', ' '),
      ),
    );
    notifyListeners();
    return true;
  }

  Future<bool> reviewCorrection({
    required int correctionId,
    required bool approve,
    String notes = '',
  }) async {
    try {
      final res = await http.put(
        Uri.parse('$_baseUrl/api/corrections/$correctionId'),
        headers: _buildHeaders(),
        body: jsonEncode({
          'action': approve ? 'approve' : 'reject',
          'reviewer_notes': notes,
        }),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        fetchCorrections();
        fetchStudents();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] reviewCorrection error: $e');
    }

    final idx = _correctionsCache.indexWhere((c) => c.id == correctionId);
    if (idx != -1) {
      final old = _correctionsCache[idx];
      _correctionsCache[idx] = PmsCorrectionRequest(
        id: old.id,
        studentId: old.studentId,
        studentName: old.studentName,
        portalId: old.portalId,
        requestedBy: old.requestedBy,
        requestedByName: old.requestedByName,
        fieldName: old.fieldName,
        oldValue: old.oldValue,
        newValue: old.newValue,
        reason: old.reason,
        status: approve ? 'approved' : 'rejected',
        reviewedBy: _currentUser?.id,
        reviewedByName: _currentUser?.name,
        reviewedAt: DateTime.now().toIso8601String().substring(0, 19).replaceAll('T', ' '),
        reviewerNotes: notes,
        createdAt: old.createdAt,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  // ======================================================================
  // DOCUMENT MANAGEMENT
  // ======================================================================

  Future<bool> uploadDocument({
    required int studentId,
    required String filePath,
    int? docIndex,
    String? customTitle,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/documents/upload');
      final req = http.MultipartRequest('POST', uri);

      final headers = _buildHeaders(isJson: false);
      req.headers.addAll(headers);

      req.fields['student_id'] = studentId.toString();
      if (docIndex != null) req.fields['doc_index'] = docIndex.toString();
      if (customTitle != null && customTitle.isNotEmpty) {
        req.fields['custom_title'] = customTitle;
      }

      req.files.add(await http.MultipartFile.fromPath('file', filePath));

      final streamed = await req.send().timeout(const Duration(seconds: 30));
      final res = await http.Response.fromStream(streamed);

      if (res.statusCode == 200) {
        syncNow();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] uploadDocument error: $e');
    }
    return false;
  }

  // ======================================================================
  // DATA IMPORT & EXPORT
  // ======================================================================

  Future<Map<String, dynamic>> importStudentsCsv(List<Map<String, String>> rows) async {
    try {
      final res = await http.post(
        Uri.parse('$_baseUrl/api/import/csv'),
        headers: _buildHeaders(),
        body: jsonEncode({'rows': rows}),
      ).timeout(const Duration(seconds: 20));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        syncNow();
        return Map<String, dynamic>.from(data);
      }
    } catch (e) {
      debugPrint('[PmsService] importStudentsCsv error: $e');
    }
    return {'success': false, 'error': 'Failed to import student rows'};
  }


  // ======================================================================
  // TASK MANAGEMENT, NOTIFICATIONS & BIOMETRICS API
  // ======================================================================

  /// Fetch tasks assigned to current student (or specified student for staff).
  Future<List<PmsStudentTask>> fetchMyTasks({String? status, int? studentId}) async {
    try {
      final queryParams = <String, String>{};
      if (status != null && status.isNotEmpty) queryParams['status'] = status;
      if (studentId != null && studentId > 0) queryParams['student_id'] = studentId.toString();

      final uri = Uri.parse('$_baseUrl/api/tasks/student').replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
      final res = await http.get(uri, headers: _buildHeaders()).timeout(const Duration(seconds: 12));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['tasks'] is List) {
          _myTasksCache = (data['tasks'] as List)
              .map((item) => PmsStudentTask.fromJson(item as Map<String, dynamic>))
              .toList();
          notifyListeners();
          return _myTasksCache;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] fetchMyTasks error: $e');
    }
    return _myTasksCache;
  }

  /// Fetch single task assignment detail and audit history.
  Future<Map<String, dynamic>?> fetchTaskDetail(int studentTaskId) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/tasks/detail?id=$studentTaskId');
      final res = await http.get(uri, headers: _buildHeaders()).timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['task'] is Map) {
          return Map<String, dynamic>.from(data['task']);
        }
      }
    } catch (e) {
      debugPrint('[PmsService] fetchTaskDetail error: $e');
    }
    return null;
  }

  /// Student submits completed task for review.
  Future<bool> submitTask({required int studentTaskId, String notes = ''}) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/tasks/submit');
      final res = await http.post(
        uri,
        headers: _buildHeaders(),
        body: jsonEncode({
          'student_task_id': studentTaskId,
          'notes': notes,
        }),
      ).timeout(const Duration(seconds: 12));

      if (res.statusCode == 200) {
        await fetchMyTasks();
        await fetchStudentProgress();
        return true;
      } else {
        final err = jsonDecode(res.body);
        debugPrint('[PmsService] submitTask rejected: ${err['error']}');
      }
    } catch (e) {
      debugPrint('[PmsService] submitTask error: $e');
    }
    return false;
  }

  /// Record Android native or external biometric verification event.
  Future<bool> recordBiometricVerification({
    required int studentTaskId,
    required int studentId,
    String method = 'android_native_biometric',
    String result = 'Verified',
    String deviceInfo = 'Android Device',
    String errorMessage = '',
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/biometrics/verify');
      final res = await http.post(
        uri,
        headers: _buildHeaders(),
        body: jsonEncode({
          'student_task_id': studentTaskId,
          'student_id': studentId,
          'method': method,
          'result': result,
          'device_info': deviceInfo,
          'error_message': errorMessage,
        }),
      ).timeout(const Duration(seconds: 12));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        await fetchMyTasks();
        return data['verified'] == true;
      }
    } catch (e) {
      debugPrint('[PmsService] recordBiometricVerification error: $e');
    }
    return false;
  }

  /// Fetch overall student task processing progress.
  Future<PmsStudentProgress?> fetchStudentProgress([int? studentId]) async {
    try {
      final queryParams = <String, String>{};
      if (studentId != null && studentId > 0) queryParams['student_id'] = studentId.toString();

      final uri = Uri.parse('$_baseUrl/api/student/progress').replace(queryParameters: queryParams.isNotEmpty ? queryParams : null);
      final res = await http.get(uri, headers: _buildHeaders()).timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['progress'] is Map) {
          _myProgress = PmsStudentProgress.fromJson(data['progress'] as Map<String, dynamic>);
          notifyListeners();
          return _myProgress;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] fetchStudentProgress error: $e');
    }
    return _myProgress;
  }

  /// Fetch in-app notifications.
  Future<List<PmsNotificationItem>> fetchNotifications() async {
    try {
      final uri = Uri.parse('$_baseUrl/api/notifications');
      final res = await http.get(uri, headers: _buildHeaders()).timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        if (data['notifications'] is List) {
          _notificationsCache = (data['notifications'] as List)
              .map((item) => PmsNotificationItem.fromJson(item as Map<String, dynamic>))
              .toList();
          _unreadNotificationsCount = data['unread_count'] is int ? data['unread_count'] : 0;
          notifyListeners();
          return _notificationsCache;
        }
      }
    } catch (e) {
      debugPrint('[PmsService] fetchNotifications error: $e');
    }
    return _notificationsCache;
  }

  /// Mark single notification as read.
  Future<bool> markNotificationRead(int notificationId) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/notifications/read');
      final res = await http.post(
        uri,
        headers: _buildHeaders(),
        body: jsonEncode({'notification_id': notificationId}),
      ).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        fetchNotifications();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] markNotificationRead error: $e');
    }
    return false;
  }

  /// Mark all notifications as read.
  Future<bool> markAllNotificationsRead() async {
    try {
      final uri = Uri.parse('$_baseUrl/api/notifications/read-all');
      final res = await http.post(uri, headers: _buildHeaders()).timeout(const Duration(seconds: 8));

      if (res.statusCode == 200) {
        fetchNotifications();
        return true;
      }
    } catch (e) {
      debugPrint('[PmsService] markAllNotificationsRead error: $e');
    }
    return false;
  }

  /// Register FCM push notification device token.
  Future<bool> registerDeviceToken({required String token, String platform = 'android'}) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/device/register-token');
      final res = await http.post(
        uri,
        headers: _buildHeaders(),
        body: jsonEncode({
          'device_token': token,
          'platform': platform,
          'app_version': '1.0.0',
        }),
      ).timeout(const Duration(seconds: 10));

      return res.statusCode == 200;
    } catch (e) {
      debugPrint('[PmsService] registerDeviceToken error: $e');
      return false;
    }
  }

  /// Deactivate FCM token on logout.
  Future<bool> deactivateDeviceToken(String token) async {
    try {
      final uri = Uri.parse('$_baseUrl/api/device/deactivate-token');
      final res = await http.post(
        uri,
        headers: _buildHeaders(),
        body: jsonEncode({'device_token': token}),
      ).timeout(const Duration(seconds: 8));

      return res.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
