import 'movie.dart';
class MoviePage {
  final List<Movie> movies;
  final int page;
  final int totalPages;

  MoviePage({
    required this.movies,
    required this.page,
    required this.totalPages,
  });

  factory MoviePage.fromJson(Map<String, dynamic> json) {
    return MoviePage(
    movies: (json['results'] as List)
      .map((m) => Movie.fromJson(m as Map<String, dynamic>))
      .toList(),
    page: json['page'] as int,
    totalPages: json['total_pages'] as int,
    );
  }
}