

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/movie_genres.dart';
import '../provider/movie/movie_provider.dart';
import '../repositories/movies_repo.dart';
import '../services/init_getit.dart';

class GenreUtils {
  static List<MovieGenres> movieGenresNames(List<int> genreIds , WidgetRef ref) {
    final movieState = ref.watch(moviesProvider);
    //final moviesRepository = getIt<MoviesRepo>();
    final cachedGenres = movieState.genresList;
    List<MovieGenres> genresNames = [];
    for (var genreId in genreIds) {
      var genre = cachedGenres.firstWhere(
        (g) => g.id == genreId,
        orElse: () => MovieGenres(id: 5448484, name: 'Unknown'),
      );
      genresNames.add(genre);
    }
    return genresNames;
  }
}
