import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/provider/movie/movie_state.dart';
import '../../models/movie_model.dart';
import '../../repositories/movies_repo.dart';
import '../../services/init_getit.dart';

final moviesProvider = StateNotifierProvider<MovieProvider, MovieState>(
      (_) => MovieProvider(),
);

class MovieProvider extends StateNotifier<MovieState> {
  MovieProvider() : super(MovieState());
  final MoviesRepo moviesRepository = getIt<MoviesRepo>();

  //get movies
  Future<void> getMovies() async {
    state = state.copyWith(isLoading: true);
    try {
      if (state.genresList.isEmpty) {
        final genresList = await moviesRepository.fetchGenres();
        state = state.copyWith(genresList: genresList);
      }
      List<MovieModel> movies = await moviesRepository.fetchMovies(
        page: state.currentPage,
      );
      state = state.copyWith(
        isLoading: false,
        moviesList: [...state.moviesList, ...movies],
        currentPage: state.currentPage + 1,
        fetchMoviesError: '',
      );
    } catch (e) {
      log("An error occurred in fetch movies $e");
      state = state.copyWith(fetchMoviesError: e.toString());
      rethrow;
    }finally{
      state = state.copyWith(isLoading: false);
    }
  }
}
