import 'dart:convert';

import 'package:ad_lumen/core/errors/failures.dart';
import 'package:ad_lumen/features/diagnosis/data/datasources/diagnosis_remote_data_source.dart';
import 'package:ad_lumen/features/diagnosis/data/models/diagnosis_hypothesis_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  group('DiagnosisHypothesisModel JSON Tests', () {
    test('fromJson and toJson round-trip preserves all fields', () {
      final raw = {
        'id': 'diag-42',
        'hypothesis': 'Creative Fatigue',
        'confidence': 'Moderate',
        'observation': 'Same audience saw the video repeatedly.',
        'testPlan': 'Test a fresh 3-second opening hook',
        'testDuration': '72 hours',
        'recommendedBudget': '₹750 / day',
      };

      final model = DiagnosisHypothesisModel.fromJson(raw);
      expect(model.toJson(), equals(raw));
    });

    test('fromJson safely applies fallbacks for missing or null fields', () {
      final model = DiagnosisHypothesisModel.fromJson({
        'hypothesis': null,
        'confidence': 'Exploratory',
      });

      expect(model.id, startsWith('diag-'));
      expect(model.hypothesis, isNotEmpty);
      expect(model.confidence, 'Exploratory');
      expect(model.observation, isNotEmpty);
      expect(model.testPlan, isNotEmpty);
      expect(model.testDuration, '48 to 72 hours');
      expect(model.recommendedBudget, contains('₹'));
    });

    test('fromJson handles numeric confidence and budget returned by Gemini', () {
      final model = DiagnosisHypothesisModel.fromJson({
        'hypothesis': 'Checkout friction',
        'confidence': 0.85,
        'observation': 'High drop-off at WhatsApp redirect.',
        'testPlan': 'Test Instagram DM CTA',
        'testDuration': '7 days',
        'recommendedBudget': 600.0,
      });

      expect(model.confidence, 'High');
      expect(model.recommendedBudget, '₹600 / day');
    });
  });

  group('GeminiDiagnosisDataSource HTTP & Parsing Tests', () {
    test('sends POST with headers/body and parses fenced JSON reply', () async {
      late http.Request capturedRequest;

      final mockClient = MockClient((request) async {
        capturedRequest = request;
        final geminiReply = {
          'candidates': [
            {
              'content': {
                'parts': [
                  {
                    'text': '''```json
{
  "hypothesis": "Audience Overlap",
  "confidence": "High",
  "observation": "Your two ad sets are bidding against each other.",
  "testPlan": "Combine overlapping interests into one broad ad set",
  "testDuration": "48 to 72 hours",
  "recommendedBudget": "₹800 / day"
}
```''',
                  },
                ],
              },
            },
          ],
        };
        return http.Response(
          jsonEncode(geminiReply),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final dataSource = GeminiDiagnosisDataSource(
        client: mockClient,
        apiKey: 'test-key-123',
      );

      final result = await dataSource.getGeminiDiagnosis(
        adTitle: 'Diwali Sale',
        platform: 'Instagram Reels',
        symptomDescription: 'CPA jumped',
        previousCpa: 200,
        currentCpa: 450,
      );

      expect(capturedRequest.method, 'POST');
      expect(capturedRequest.headers['x-goog-api-key'], 'test-key-123');
      expect(capturedRequest.headers['Content-Type'], contains('application/json'));
      expect(capturedRequest.body, contains('Diwali Sale'));
      expect(capturedRequest.body, contains('₹450.0'));

      expect(result.hypothesis, 'Audience Overlap');
      expect(result.recommendedBudget, '₹800 / day');
    });

    test('throws ServerFailure on non-200 HTTP status', () async {
      final mockClient = MockClient(
        (_) async => http.Response('{"error":"quota exceeded"}', 429),
      );

      final dataSource = GeminiDiagnosisDataSource(
        client: mockClient,
        apiKey: 'test-key-123',
      );

      expect(
        () => dataSource.getGeminiDiagnosis(
          adTitle: 'Test',
          platform: 'Facebook Feed',
          symptomDescription: 'No leads',
        ),
        throwsA(isA<ServerFailure>()),
      );
    });

    test('throws ServerFailure on malformed JSON text from Gemini', () async {
      final mockClient = MockClient((_) async {
        final badReply = {
          'candidates': [
            {
              'content': {
                'parts': [
                  {'text': 'not valid json {'},
                ],
              },
            },
          ],
        };
        return http.Response(jsonEncode(badReply), 200);
      });

      final dataSource = GeminiDiagnosisDataSource(
        client: mockClient,
        apiKey: 'test-key-123',
      );

      expect(
        () => dataSource.getGeminiDiagnosis(
          adTitle: 'Test',
          platform: 'Facebook Feed',
          symptomDescription: 'No leads',
        ),
        throwsA(isA<ServerFailure>()),
      );
    });
  });
}
