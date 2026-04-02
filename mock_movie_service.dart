import '../models/models.dart';

/// ExploreData serves as a data container that holds
/// list of movies, genres, and user reviews.
class ExploreData {
  final List<Movie> movies;
  final List<MovieGenre> genres;
  final List<Review> recentReviews;

  ExploreData(this.movies, this.genres, this.recentReviews);
}

/// Mock movie service that provides sample data to simulate API responses.
class MockMovieService {
  /// Batch request that gets movies, genres, and recent reviews
  Future<ExploreData> getExploreData() async {
    final movieList = await _getMovies();
    final genreList = await _getGenres();
    final reviewList = await _getRecentReviews();

    return ExploreData(movieList, genreList, reviewList);
  }

  Future<List<Movie>> _getMovies() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return movies;
  }

  Future<List<MovieGenre>> _getGenres() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return movieGenres;
  }

  Future<List<Review>> _getRecentReviews() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return reviews;
  }
}
