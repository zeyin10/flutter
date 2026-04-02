import 'package:flutter/material.dart';
import '../api/mock_movie_service.dart';
import '../components/movie_section.dart';
import '../components/genre_section.dart';
import '../components/review_section.dart';

class ExplorePage extends StatelessWidget {
  final mockService = MockMovieService();

  ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: mockService.getExploreData(),
      builder: (context, AsyncSnapshot<ExploreData> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          final movieList = snapshot.data?.movies ?? [];
          final genreList = snapshot.data?.genres ?? [];
          final reviewList = snapshot.data?.recentReviews ?? [];
          return ListView(
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            children: [
              MovieSection(movies: movieList),
              GenreSection(genres: genreList),
              ReviewSection(reviews: reviewList),
            ],
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}
