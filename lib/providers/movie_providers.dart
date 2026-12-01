import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../models/movie_page.dart';
import '../services/movie_service.dart';

import '../models/movie_detail.dart';

const tmdbToken = String.fromEnvironment('TMDB_TOKEN');

final movieServiceProvider = Provider<MovieService>((ref) {
  return MovieService(client: http.Client(), token: tmdbToken);
});

final trendingProvider = FutureProvider<MoviePage>((ref) {
  final service = ref.watch(movieServiceProvider);
  return service.getTrending(1);
});

final movieDetailProvider = 
    FutureProvider.family<MovieDetail, int>((ref, id) {
  final service = ref.watch(movieServiceProvider);
  return service.getMovieDetail(id);
});