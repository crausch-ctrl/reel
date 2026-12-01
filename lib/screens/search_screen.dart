import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/movie_providers.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trending = ref.watch(trendingProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Reel')),
      body: trending.when(
        loading: () => const Center(child:CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
        data: (page) => ListView.builder(
          itemCount: page.movies.length,
          itemBuilder: (context, index) {
            final movie = page.movies[index];
            return ListTile(title: Text(movie.title));
          },
        ),
      ),
    );
  }
}