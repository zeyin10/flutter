import 'package:flutter/material.dart';

import '../models/movie_genre.dart';

// Map genre names to icons since we don't have real assets
const Map<String, IconData> _genreIcons = {
  'Action': Icons.local_fire_department,
  'Drama': Icons.theater_comedy,
  'Comedy': Icons.sentiment_very_satisfied,
  'Horror': Icons.nights_stay,
  'Sci-Fi': Icons.rocket_launch,
  'Romance': Icons.favorite,
  'Thriller': Icons.search,
  'Animation': Icons.animation,
  'Documentary': Icons.camera_alt,
  'Fantasy': Icons.auto_awesome,
  'Crime': Icons.gavel,
  'Adventure': Icons.explore,
};

const Map<String, Color> _genreColors = {
  'Action': Colors.red,
  'Drama': Colors.purple,
  'Comedy': Colors.orange,
  'Horror': Colors.grey,
  'Sci-Fi': Colors.blue,
  'Romance': Colors.pink,
  'Thriller': Colors.deepOrange,
  'Animation': Colors.yellow,
  'Documentary': Colors.teal,
  'Fantasy': Colors.indigo,
  'Crime': Colors.brown,
  'Adventure': Colors.green,
};

class GenreCard extends StatelessWidget {
  final MovieGenre genre;

  const GenreCard({
    super.key,
    required this.genre,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);
    final color = _genreColors[genre.name] ?? Colors.blueGrey;
    final icon = _genreIcons[genre.name] ?? Icons.movie;

    return Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8.0)),
            child: Container(
              height: 80,
              color: color.withOpacity(0.8),
              child: Center(
                child: Icon(icon, color: Colors.white, size: 36),
              ),
            ),
          ),
          ListTile(
            dense: true,
            title: Text(genre.name, style: textTheme.titleSmall),
            subtitle: Text('${genre.numberOfMovies} titles', style: textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}
