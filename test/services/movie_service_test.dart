import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:reel/services/movie_service.dart';

void main() {
  test('searchMovies returns movies on success', () async {
    // A fake client that always answers 200 with this JSON
    final client = MockClient((request) async {
      return http.Response(
        jsonEncode({
          'page': 1,
          'total_pages': 3,
          'results': [
            {
              'id': 27205,
              'title': 'Inception',
              'poster_path': '/abc.jpg',
              'release_date': '2010-07-15',
              'vote_average': 8.4,
            },
          ],
        }),
        200,
      );
    });

    final service = MovieService(client: client, token: 'fake-token');

    final result = await service.searchMovies('inception', 1);

    expect(result.movies.length, 1);
    expect(result.movies.first.title, 'Inception');
    expect(result.totalPages, 3);
  });

  test('searchMovies throws on 401', () async {
  // 1. Fake client that always says "bad token"
  final client = MockClient((request) async {
    return http.Response('{"status_message": "Invalid API key"}', 401);
  });

  // 2. Make the service with the fake client
  final service = MovieService(client: client, token: 'bad-token');

  // 3. Check that searching throws an error
  await expectLater(
    service.searchMovies('inception', 1),
    throwsException,
  );
});
}
