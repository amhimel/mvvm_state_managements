import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/models/movie_genres.dart';
import 'package:mvvm_statemanagements/repositories/movies_repo.dart';
import 'package:provider/provider.dart';

import '../provider/movie_provider.dart';
import '../services/init_getit.dart';

class GenreUtils {
  static List<MovieGenres> movieGenresNames(
    List<int> genreIds,
    BuildContext context,
  ) {
    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);
    final moviesRepository = getIt<MoviesRepo>();
    final cachedGenres = moviesProvider
        .genresList; //TODO: We need to get the correct cachedGenres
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
