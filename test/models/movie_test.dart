import 'package:flutter_test/flutter_test.dart';
import 'package:reel/models/movie.dart';

void main() {
  test('parses a full movie', () {
    final json = {
      'id': 27205,
      'title': 'Inception',
      'poster_path': '/abc.jpg',
      'release_date': '2010-07-15',
      'vote_average': 8.4,
    };


    final movie = Movie.fromJson(json);

    expect(movie.id, 27205);
    expect(movie.title, 'Inception');
    expect(movie.posterPath, '/abc.jpg');
    expect(movie.rating, 8.4);
  });

  test('handles a null poster', () {
    final json = {
      'id': 27205,
      'title': 'Inception',
      'poster_path': null,
      'release_date': '2010-07-15',
      'vote_average': 8.4,
    };
    final movie = Movie.fromJson(json);

    expect(movie.id, 27205);
    expect(movie.title, 'Inception');
    expect(movie.posterPath, isNull);
    expect(movie.rating, 8.4);
  });

  test('handles an empty release date', () {
    final json = {
      'id': 27205,
      'title': 'Inception',
      'poster_path': '/abc.jpg',
      'release_date': '',
      'vote_average': 8.4,
    };
    final movie = Movie.fromJson(json);

    expect(movie.id, 27205);
    expect(movie.title, 'Inception');
    expect(movie.posterPath, '/abc.jpg');
    expect(movie.rating, 8.4);
    expect(movie.releaseDate, '');
  });
}