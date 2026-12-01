import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/movie.dart';
import 'movie_providers.dart';

class SearchState {
  final String query;
  final List<Movie> movies;
  final int page;
  final int totalPages;
  final bool isLoadingMore;

  const SearchState({
    required this.query,
    required this.movies,
    required this.page,
    required this.totalPages,
    this.isLoadingMore = false,
  });

  bool get hasMore => page < totalPages;

  SearchState copyWith({
    List<Movie>? movies,
    int? page,
    int? totalPages,
    bool? isLoadingMore,
  }) {
    return SearchState(
      query: query,
      movies: movies ?? this.movies,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class MovieSearchController extends AsyncNotifier<SearchState> {
  Timer? _debounce;
  String _query = '';

  @override
  Future<SearchState> build() {
    ref.onDispose(() => _debounce?.cancel());
    return _fetch('', 1);
  }

  Future<SearchState> _fetch(String query, int page) async {
    final service = ref.read(movieServiceProvider);
    final result = query.isEmpty
        ? await service.getTrending(page)
        : await service.searchMovies(query, page);
    return SearchState(
      query: query,
      movies: result.movies,
      page: result.page,
      totalPages: result.totalPages,
    );
  }

  void onQueryChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      search(text.trim());
    });
  }

  Future<void> search(String query) async {
    _query = query;
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() => _fetch(query, 1));
    if (query == _query) state = result;
  }

  Future<void> retry() => search(_query);

  Future<void> loadNextPage() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasMore) return;

    state = AsyncData(current.copyWith(isLoadingMore: true));
    try {
      final next = await _fetch(current.query, current.page + 1);
      state = AsyncData(
        current.copyWith(
          movies: [...current.movies, ...next.movies],
          page: next.page,
          totalPages: next.totalPages,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      state = AsyncData(current.copyWith(isLoadingMore: false));
    }
  }
}

final searchControllerProvider =
    AsyncNotifierProvider<MovieSearchController, SearchState>(
      MovieSearchController.new,
    );
