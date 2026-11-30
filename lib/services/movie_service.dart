import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/movie_detail.dart';
import '../models/movie_page.dart';

class MovieService {
  final http.Client client;
  final String token;

  MovieService({required this.client, required this.token});

  static const String _baseUrl = 'https://api.themoviedb.org/3';

  Future<MoviePage> searchMovies(String query, int page) async {
    final uri = Uri.parse('$_baseUrl/search/movie')
        .replace(queryParameters: {'query': query, 'page': '$page'});

    final response = await client.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200) {
      throw Exception('Search failed: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return MoviePage.fromJson(json);
  }

  Future<MoviePage> getTrending(int page) async {
    final uri = Uri.parse('$_baseUrl/trending/movie/week')
        .replace(queryParameters: {'page': '$page'});

    final response = await client.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200) {
      throw Exception('Trending failed: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return MoviePage.fromJson(json);
  }

  Future<MovieDetail> getMovieDetail(int id) async {
    final uri = Uri.parse('$_baseUrl/movie/$id');

    final response = await client.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode != 200) {
      throw Exception('Movie detail failed: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return MovieDetail.fromJson(json);
  }
}
