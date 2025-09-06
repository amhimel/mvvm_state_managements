import '../../models/movie_genres.dart';
import '../../models/movie_model.dart';

class MovieState {
  final int currentPage;
  final List<MovieModel> moviesList;
  final List<MovieGenres> genresList;
  final bool isLoading;
  final String fetchMoviesError;
  MovieState({
    this.currentPage = 1,
    this.moviesList = const [],
    this.genresList = const [],
    this.isLoading = false,
    this.fetchMoviesError = '',
  });

  MovieState copyWith({
    int? currentPage,
    List<MovieModel>? moviesList,
    List<MovieGenres>? genresList,
    bool? isLoading,
    String? fetchMoviesError,
  }) {
    return MovieState(
      currentPage: currentPage ?? this.currentPage,
      moviesList: moviesList ?? this.moviesList,
      genresList: genresList ?? this.genresList,
      isLoading: isLoading ?? this.isLoading,
      fetchMoviesError: fetchMoviesError ?? this.fetchMoviesError,
    );
  }

}
