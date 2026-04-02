class MovieGenre {
  String name;
  int numberOfMovies;
  String imageUrl;

  MovieGenre(this.name, this.numberOfMovies, this.imageUrl);
}

List<MovieGenre> movieGenres = [
  MovieGenre('Action', 38, 'assets/genres/action.png'),
  MovieGenre('Drama', 52, 'assets/genres/drama.png'),
  MovieGenre('Comedy', 44, 'assets/genres/comedy.png'),
  MovieGenre('Horror', 29, 'assets/genres/horror.png'),
  MovieGenre('Sci-Fi', 31, 'assets/genres/scifi.png'),
  MovieGenre('Romance', 36, 'assets/genres/romance.png'),
  MovieGenre('Thriller', 27, 'assets/genres/thriller.png'),
  MovieGenre('Animation', 18, 'assets/genres/animation.png'),
  MovieGenre('Documentary', 22, 'assets/genres/documentary.png'),
  MovieGenre('Fantasy', 25, 'assets/genres/fantasy.png'),
  MovieGenre('Crime', 33, 'assets/genres/crime.png'),
  MovieGenre('Adventure', 41, 'assets/genres/adventure.png'),
];
