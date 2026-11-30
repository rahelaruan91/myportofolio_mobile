import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  test('GET experiences publik memetakan JSON ke model', () async {
    final client = ApiClient(
      baseUrl: 'https://example.test',
      client: MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/v1/experiences/');
        expect(request.headers['Authorization'], isNull);

        return http.Response(
          jsonEncode([
            {
              'id': 'experience-1',
              'title': 'Asisten Dosen',
              'description': 'Membantu kelas.',
              'category': 'part-time',
              'category_label': 'Part-Time',
              'thumbnail': null,
              'started_at': '2026-10-01T00:00:00Z',
              'ended_at': null,
              'is_ongoing': true,
              'star_count': 0,
              'is_starred': false,
              'starred_by_names': '',
            }
          ]),
          200,
        );
      }),
    );

    final result = await client.getExperiences();

    expect(result.single.title, 'Asisten Dosen');
    expect(result.single.categoryLabel, 'Part-Time');
    expect(result.single.isOngoing, isTrue);
  });

  test('POST mengirim token dan tidak mengirim ID server', () async {
    final client = ApiClient(
      baseUrl: 'https://example.test',
      client: MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.headers['Authorization'], 'Token test-token');

        final body = jsonDecode(request.body) as Map<String, dynamic>;
        expect(body['title'], 'Asisten Dosen');
        expect(body['category'], 'part-time');
        expect(body.containsKey('id'), isFalse);

        return http.Response(
          jsonEncode({
            'id': 'server-id',
            'title': 'Asisten Dosen',
            'description': 'Membantu kelas.',
            'category': 'part-time',
            'category_label': 'Part-Time',
            'thumbnail': null,
            'started_at': '2026-10-01T00:00:00Z',
            'ended_at': null,
            'is_ongoing': true,
            'star_count': 0,
            'is_starred': false,
            'starred_by_names': '',
          }),
          201,
        );
      }),
    );

    final created = await client.createExperience(
      const Experience(
        title: 'Asisten Dosen',
        description: 'Membantu kelas.',
        category: 'part-time',
      ),
      token: 'test-token',
    );

    expect(created.id, 'server-id');
  });
}