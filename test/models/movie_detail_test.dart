import 'package:flutter_test/flutter_test.dart';
import 'package:reel/models/movie_detail.dart';

void main() {
  test('handles a null poster', () {
    final json = {
      'id': 27205,
      'title': 'Inception',
      'tagline': 'Your mind is the scene of the crime',
      'overview': 'A thief who steals secrets through dreams',
      'poster_path': null,
      'backdrop_path': '/back.jpg',
      'release_date': '2010-07-15',
      'runtime': 148,
      'vote_average': 8.4,
      'genres': [
        {'id': 28, 'name': 'Action'},
        {'id': 878,'name': 'Science Fiction'},
      ],
    };
    final detail = MovieDetail.fromJson(json);


    expect(detail.posterPath, isNull);
    expect(detail.title, 'Inception');
    expect(detail.genres, ['Action', 'Science Fiction']);
  });


  test('handles an empty release date', () {
    final json = {
      'id': 27205,
      'title': 'Inception',
      'tagline': 'Your mind is the scene of the crime',
      'overview': 'A thief who steals secrets through dreams',
      'poster_path': '/abc.jpg',
      'backdrop_path': '/back.jpg',
      'release_date': '',
      'runtime': 148,
      'vote_average': 8.4,
      'genres': [
        {'id': 28, 'name': 'Action'},
        {'id': 878,'name': 'Science Fiction'},
      ],
    };
    final detail = MovieDetail.fromJson(json);


    expect(detail.posterPath, '/abc.jpg');
    expect(detail.title, 'Inception');
    expect(detail.genres, ['Action', 'Science Fiction']);
    expect(detail.releaseDate, '');
  });

  test('handles a null runtime', () {
    final json = {
      'id': 27205,
      'title': 'Inception',
      'tagline': 'Your mind is the scene of the crime',
      'overview': 'A thief who steals secrets through dreams',
      'poster_path': '/abc.jpg',
      'backdrop_path': '/back.jpg',
      'release_date': '2010-07-15',
      'runtime': null,
      'vote_average': 8.4,
      'genres': [
        {'id': 28, 'name': 'Action'},
        {'id': 878,'name': 'Science Fiction'},
      ],
    };
    final detail = MovieDetail.fromJson(json);


    expect(detail.posterPath, '/abc.jpg');
    expect(detail.title, 'Inception');
    expect(detail.genres, ['Action', 'Science Fiction']);
    expect(detail.releaseDate, '2010-07-15');
    expect(detail.runtime, isNull);
  });
}