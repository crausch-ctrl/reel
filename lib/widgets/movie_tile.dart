import 'package:material_ui/material_ui.dart';

import '../models/movie.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;

  const MovieTile({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), 
      child: Row( 
        children: [
          ClipRRect( 
            borderRadius: BorderRadius.circular(8),
            child: SizedBox( 
              width: 60,
              height: 90,
              child: movie.posterPath == null
                ? _placeholder()
                : Image.network(
                  'https://image.tmdb.org/t/p/w342${movie.posterPath}',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) => _placeholder(),
                ),
            ),
          ),
          const SizedBox(height: 4),
          Text(movie.year.isEmpty ? 'Unknown year' : movie.year),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.star, size:16, color: Colors.amber),
              const SizedBox(width: 4),
              Text('${movie.rating.toStringAsFixed(1)} / 10'),
            ],
          ),
        ],
      ),
    ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: Colors.grey.shade300,
      child:const Icon(Icons.movie, color: Colors.grey),
    );
  }
}