import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class ChatbotService {
  static const String baseUrl =
      'https://web-production-02b1d.up.railway.app';

  static const Duration _requestTimeout = Duration(seconds: 25);

  static String generateSessionId() {
    final random = Random.secure();
    final bytes = List<int>.generate(12, (_) => random.nextInt(256));
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return 'scholarshiphive_${DateTime.now().microsecondsSinceEpoch}_$hex';
  }

  static String extractReply(dynamic data, String fallbackBody) {
    if (data is Map<String, dynamic>) {
      for (final key in const ['response', 'reply', 'answer', 'message', 'content']) {
        final value = data[key];
        if (value != null) {
          return value.toString();
        }
      }
    }
    return fallbackBody;
  }

  static Future<String> sendMessage({
    required String message,
    required String sessionId,
    String endpointBaseUrl = baseUrl,
    http.Client? client,
  }) async {
    final ownedClient = client == null;
    final activeClient = client ?? http.Client();
    final normalizedBase = endpointBaseUrl.trim().replaceAll(RegExp(r'/+$'), '');

    try {
      final response = await activeClient
          .post(
            Uri.parse('$normalizedBase/chat'),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({
              'message': message,
              'session_id': sessionId,
            }),
          )
          .timeout(_requestTimeout);

      if (response.statusCode == 200) {
        final dynamic data = jsonDecode(response.body);
        return extractReply(data, response.body);
      }
      return 'Server error: ${response.statusCode}';
    } catch (e) {
      return 'Unable to connect to the AI server.\n$e';
    } finally {
      if (ownedClient) {
        activeClient.close();
      }
    }
  }
}