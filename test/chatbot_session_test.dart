import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:scholarship_hive/services/chatbot_services.dart';

void main() {
  group('Chatbot Service & Session ID Tests', () {
    test('generateSessionId creates unique, non-static session IDs', () {
      final first = ChatbotService.generateSessionId();
      final second = ChatbotService.generateSessionId();

      expect(first, startsWith('scholarshiphive_'));
      expect(second, startsWith('scholarshiphive_'));
      expect(first, isNot('flutter_user_001'));
      expect(second, isNot('flutter_user_001'));
      expect(first, isNot(equals(second)));
    });

    test('extractReply handles standard and fallback response payload keys', () {
      expect(ChatbotService.extractReply({'response': 'ok1'}, 'raw'), 'ok1');
      expect(ChatbotService.extractReply({'reply': 'ok2'}, 'raw'), 'ok2');
      expect(ChatbotService.extractReply({'answer': 'ok3'}, 'raw'), 'ok3');
      expect(ChatbotService.extractReply({'message': 'ok4'}, 'raw'), 'ok4');
      expect(ChatbotService.extractReply({'content': 'ok5'}, 'raw'), 'ok5');
      expect(ChatbotService.extractReply({'other': 'x'}, 'raw'), 'raw');
    });

    test('sendMessage sends session_id and parses reply without hitting live network', () async {
      final mockClient = MockClient((request) async {
        expect(request.url.toString(), 'https://example.invalid/chat');
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['message'], 'Hello');
        expect(body['session_id'], 'sess_123');
        return http.Response(jsonEncode({'reply': 'Hi student!'}), 200);
      });

      final reply = await ChatbotService.sendMessage(
        message: 'Hello',
        sessionId: 'sess_123',
        endpointBaseUrl: 'https://example.invalid/',
        client: mockClient,
      );
      expect(reply, 'Hi student!');
    });
  });
}
