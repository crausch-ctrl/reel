class MovieDetail {
  // fields go here
  final int id;
  final String title;
  final String? posterPath;
  final String releaseDate;
  final double rating;
  final String? tagline;
  final String overview;
  final String? backdropPath;
  final int? runtime;
  final List<String> genres;

  // constructor goes here
  MovieDetail({
    required this.id,
    required this.title,
    this.posterPath,
    required this.releaseDate,
    required this.rating,
    this.tagline,
    required this.overview,
    this.backdropPath,
    this.runtime,
    required this.genres,
  });
  // fromJson goes here
  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      id: json['id'] as int,
      title: json['title'] as String,
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String,
      rating: (json['vote_average'] as num).toDouble(),
      tagline: json['tagline'] as String?,
      overview: json['overview'] as String,
      backdropPath: json['backdrop_path'] as String?,
      runtime: json['runtime'] as int?,
      genres: (json['genres'] as List)
        .map((g) => g['name'] as String)
        .toList(),
    );
  }
}