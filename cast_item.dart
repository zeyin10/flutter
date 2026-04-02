import 'package:flutter/material.dart';

import '../models/movie.dart';

class CastItem extends StatelessWidget {
  final CastMember castMember;

  const CastItem({super.key, required this.castMember});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: _buildListTile()),
        _buildAvatar(colorScheme),
      ],
    );
  }

  Widget _buildListTile() {
    return ListTile(
      contentPadding: const EdgeInsets.all(8.0),
      title: Text(castMember.name),
      subtitle: _buildSubtitle(),
    );
  }

  Widget _buildSubtitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.person_outline, size: 14, color: Colors.grey),
            const SizedBox(width: 4),
            Text(
              castMember.role,
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAvatar(ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage(castMember.imageUrl),
        onBackgroundImageError: (_, __) {},
        child: const Icon(Icons.person),
      ),
    );
  }
}
