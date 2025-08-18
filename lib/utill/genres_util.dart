import '../models/movie_genres.dart';
import '../repositories/movies_repo.dart';
import '../services/init_getit.dart';

class GenresUtil {
  static List<MovieGenres> movieGenresNames(List<int> genresId) {
    final _movieRepository = getIt<MoviesRepo>();
    //final cacheGenres = _movieRepository.cacheGenres;
    final cacheGenres = [];
    final List<MovieGenres> genresNames = [];
    for (var genresId in genresId) {
      var genres = cacheGenres.firstWhere(
        (element) => element.id == genresId,
        orElse: () => MovieGenres(id: 5448484, name: 'Unknown Genre'),
      );
      genresNames.add(genres);
    }
    return genresNames;
  }
}
