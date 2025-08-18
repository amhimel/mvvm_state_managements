import 'package:mvvm_statemanagements/services/api_service.dart';

import '../models/movie_genres.dart';
import '../models/movie_model.dart';

class MoviesRepo {
  final ApiService _apiService;

  MoviesRepo(this._apiService);

  Future<List<MovieModel>> fetchMovies({int page = 1}) async {
    return await _apiService.fetchMovies(page: page);
  }

  //List<MovieGenres> cacheGenres = [];
  Future<List<MovieGenres>> fetchGenres() async {
    //return cacheGenres = await _apiService.fetchGenres();
    return  await _apiService.fetchGenres();
  }
}
