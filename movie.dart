class CastMember {
  final String name;
  final String role;
  final String imageUrl;

  CastMember({
    required this.name,
    required this.role,
    required this.imageUrl,
  });
}

class Movie {
  String id;
  String title;
  String synopsis;
  String genre;
  String director;
  String releaseYear;
  double rating;
  int durationMinutes;
  String posterUrl;
  String backdropUrl;
  List<CastMember> cast;

  Movie(
    this.id,
    this.title,
    this.synopsis,
    this.genre,
    this.director,
    this.releaseYear,
    this.rating,
    this.durationMinutes,
    this.posterUrl,
    this.backdropUrl,
    this.cast,
  );

  String getRatingAndDuration() {
    final hours = durationMinutes ~/ 60;
    final minutes = durationMinutes % 60;
    return 'Rating: ${rating.toStringAsFixed(1)} ★ | ${hours}h ${minutes}m';
  }

  String getFormattedDuration() {
    final hours = durationMinutes ~/ 60;
    final minutes = durationMinutes % 60;
    return '${hours}h ${minutes}m';
  }
}

List<Movie> movies = [
  Movie(
    '1',
    'Stellar Odyssey',
    'A lone astronaut embarks on a dangerous mission to the edge of the solar system, only to discover an alien signal that could change humanity forever.',
    'Sci-Fi, Adventure, Drama',
    'Elena Vasquez',
    '2024',
    4.8,
    142,
    'assets/movies/stellar_odyssey.webp',
    'assets/movies/stellar_odyssey_bg.webp',
    [
      CastMember(name: 'James Carter', role: 'Commander Noah', imageUrl: 'https://i.pravatar.cc/150?img=11'),
      CastMember(name: 'Priya Sharma', role: 'Dr. Aiko Tanaka', imageUrl: 'https://i.pravatar.cc/150?img=5'),
      CastMember(name: 'Lucas Mendes', role: 'Engineer Reyes', imageUrl: 'https://i.pravatar.cc/150?img=14'),
    ],
  ),
  Movie(
    '2',
    'Crimson Tides',
    'A grizzled detective and a rookie partner race against time to stop a serial arsonist terrorizing the coastal city of Maravale before the next full moon.',
    'Thriller, Crime, Mystery',
    'Samuel Okafor',
    '2024',
    4.3,
    118,
    'assets/movies/crimson_tides.webp',
    'assets/movies/crimson_tides_bg.webp',
    [
      CastMember(name: 'Fiona Blake', role: 'Det. Sarah Marsh', imageUrl: 'https://i.pravatar.cc/150?img=9'),
      CastMember(name: 'Diego Romero', role: 'Officer Liam Park', imageUrl: 'https://i.pravatar.cc/150?img=18'),
    ],
  ),
  Movie(
    '3',
    'The Last Garden',
    'In a dystopian future where nature is extinct, a botanist discovers a hidden greenhouse holding the last living seeds on Earth.',
    'Drama, Sci-Fi',
    'Mei Lin',
    '2023',
    4.6,
    125,
    'assets/movies/last_garden.webp',
    'assets/movies/last_garden_bg.webp',
    [
      CastMember(name: 'Amara Nwosu', role: 'Dr. Zoe Holt', imageUrl: 'https://i.pravatar.cc/150?img=47'),
      CastMember(name: 'Theo Winters', role: 'Marcus Veen', imageUrl: 'https://i.pravatar.cc/150?img=15'),
    ],
  ),
  Movie(
    '4',
    'Neon Phantom',
    'A hacker uncovers a conspiracy inside a megacorporation that controls the city\'s AI police force, putting their life — and every citizen — at risk.',
    'Action, Cyberpunk, Thriller',
    'Kenji Watanabe',
    '2024',
    4.1,
    134,
    'assets/movies/neon_phantom.webp',
    'assets/movies/neon_phantom_bg.webp',
    [
      CastMember(name: 'Yuki Tanaka', role: 'Zero', imageUrl: 'https://i.pravatar.cc/150?img=29'),
      CastMember(name: 'Chris Adler', role: 'Ghost', imageUrl: 'https://i.pravatar.cc/150?img=52'),
    ],
  ),
  Movie(
    '5',
    'Whispers in Amber',
    'A young archivist finds love letters sealed inside a 1920s time capsule, setting off a time-bending mystery across generations.',
    'Romance, Mystery, Drama',
    'Claire Beaumont',
    '2023',
    4.5,
    108,
    'assets/movies/whispers_amber.webp',
    'assets/movies/whispers_amber_bg.webp',
    [
      CastMember(name: 'Sofia Reyes', role: 'Ella', imageUrl: 'https://i.pravatar.cc/150?img=44'),
      CastMember(name: 'Noah Kim', role: 'Henry', imageUrl: 'https://i.pravatar.cc/150?img=65'),
    ],
  ),
  Movie(
    '6',
    'Iron Hollow',
    'Two rival families in a small mining town clash over a legendary ore deposit — until both discover something far more dangerous living beneath the mountain.',
    'Western, Horror',
    'Raj Patel',
    '2024',
    3.9,
    111,
    'assets/movies/iron_hollow.webp',
    'assets/movies/iron_hollow_bg.webp',
    [
      CastMember(name: 'Ben Calloway', role: 'Cole Duggan', imageUrl: 'https://i.pravatar.cc/150?img=7'),
      CastMember(name: 'Lena Cross', role: 'Ruth Harlan', imageUrl: 'https://i.pravatar.cc/150?img=49'),
    ],
  ),
];
