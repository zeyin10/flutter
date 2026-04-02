import 'package:flutter/material.dart';

import '../models/movie_genre.dart';
import 'genre_card.dart';

class GenreSection extends StatelessWidget {
  final List<MovieGenre> genres;

  const GenreSection({super.key, required this.genres});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            'Browse by Genre',
            style: textTheme.headlineSmall,
          ),
        ),
        SizedBox(
          height: 170,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: genres.length,
            itemBuilder: (context, index) => SizedBox(
              width: 130,
              child: GenreCard(genre: genres[index]),
            ),
          ),
        ),
      ],
    );
  }
}
