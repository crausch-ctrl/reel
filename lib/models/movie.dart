class Movie {
  // fields go here
  final int id;
  final String title;
  final String? posterPath;
  final String releaseDate;
  final double rating;

  // constructor goes here
  Movie({
    required this.id,
    required this.title,
    this.posterPath,
    required this.releaseDate,
    required this.rating,
  });
  // fromJson goes here
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as int,
      title: json['title'] as String,
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String,
      rating: (json['vote_average'] as num).toDouble(),
    );
  }

  String get year {
    if(releaseDate.length >=4) {
      return releaseDate.substring(0,4);
    }
    return '';
  }
}
