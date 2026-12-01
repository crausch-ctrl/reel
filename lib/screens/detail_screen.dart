import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../models/movie_detail.dart';
import '../providers/movie_providers.dart';
import '../widgets/error_view.dart';

class DetailScreen extends ConsumerWidget {
  final int movieId;

  const DetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(movieDetailProvider(movieId));

    return Scaffold(
      appBar: AppBar(),
      body: detail.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => ErrorView(
          message: 'Could not load this movie.',
          onRetry: () => ref.invalidate(movieDetailProvider(movieId)),
        ),
        data: (movie) => _DetailBody(movie: movie),
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final MovieDetail movie;

  const _DetailBody({required this.movie});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final info = [movie.year, movie.formattedRuntime]
        .where((s) => s.isNotEmpty)
        .join(' • ');

    return ListView(
      children: [
        // Backdrop
        AspectRatio(
          aspectRatio: 16 / 9,
          child: movie.backdropPath == null
              ? Container(color: Colors.grey.shade300)
              : Image.network(
                  'https://image.tmdb.org/t/p/w780${movie.backdropPath}',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) =>
                      Container(color: Colors.grey.shade300),
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poster
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 100,
                  height: 150,
                  child: movie.posterPath == null
                      ? Container(
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.movie, color: Colors.grey),
                        )
                      : Image.network(
                          'https://image.tmdb.org/t/p/w342${movie.posterPath}',
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              const SizedBox(width: 16),
              // Title, tagline, year/runtime, rating
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie.title, style: textTheme.titleLarge),
                    if (movie.tagline != null && movie.tagline!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        movie.tagline!,
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                    if (info.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(info),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text('${movie.rating.toStringAsFixed(1)} / 10'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Genres as chips
        if (movie.genres.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: movie.genres.map((g) => Chip(label: Text(g))).toList(),
            ),
          ),
        // Overview
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            movie.overview.isEmpty ? 'No overview available.' : movie.overview,
          ),
        ),
      ],
    );
  }
}