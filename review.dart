class Review {
  String id;
  String profileImageUrl;
  String username;
  String comment;
  double rating;
  String movieTitle;
  String timestamp; // minutes ago

  Review(
    this.id,
    this.profileImageUrl,
    this.username,
    this.comment,
    this.rating,
    this.movieTitle,
    this.timestamp,
  );
}

List<Review> reviews = [
  Review(
    '1',
    'https://i.pravatar.cc/150?img=12',
    'CinemaFan99',
    'Stellar Odyssey blew my mind — the final act had me on the edge of my seat!',
    5.0,
    'Stellar Odyssey',
    '10',
  ),
  Review(
    '2',
    'https://i.pravatar.cc/150?img=5',
    'MovieBuff_Sara',
    'Crimson Tides had incredible pacing. Best thriller I\'ve seen this year.',
    4.5,
    'Crimson Tides',
    '25',
  ),
  Review(
    '3',
    'https://i.pravatar.cc/150?img=33',
    'FilmCritic_Kai',
    'The Last Garden is a visual masterpiece. Mei Lin has outdone herself.',
    4.8,
    'The Last Garden',
    '40',
  ),
  Review(
    '4',
    'https://i.pravatar.cc/150?img=21',
    'NightOwlViewer',
    'Neon Phantom is peak cyberpunk. The world-building is insane.',
    4.0,
    'Neon Phantom',
    '55',
  ),
  Review(
    '5',
    'https://i.pravatar.cc/150?img=48',
    'RomanticReels',
    'Whispers in Amber made me cry twice. A beautifully crafted love story.',
    4.7,
    'Whispers in Amber',
    '80',
  ),
  Review(
    '6',
    'https://i.pravatar.cc/150?img=61',
    'HorrorJunkie',
    'Iron Hollow scared me more than I expected for a Western. Loved every minute.',
    3.9,
    'Iron Hollow',
    '100',
  ),
  Review(
    '7',
    'https://i.pravatar.cc/150?img=17',
    'CasualWatcher',
    'Watched Stellar Odyssey with the family — everyone loved it!',
    4.5,
    'Stellar Odyssey',
    '130',
  ),
  Review(
    '8',
    'https://i.pravatar.cc/150?img=26',
    'SciFiNerd42',
    'Hard sci-fi fans will appreciate every detail in Stellar Odyssey.',
    5.0,
    'Stellar Odyssey',
    '150',
  ),
];
