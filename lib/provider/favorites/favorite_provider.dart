import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/provider/favorites/favorite_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/movie_model.dart';

final favoriteProvider = StateNotifierProvider<FavoriteProvider, FavoriteState>(
  (_) => FavoriteProvider(),
);

class FavoriteProvider extends StateNotifier<FavoriteState> {
  FavoriteProvider() : super(FavoriteState());
  final favKey = 'favoriteMovies';

  bool isFavorite(MovieModel movieModel) {
    return state.favoritesList.any((movie) => movie.id == movieModel.id);
  }

  void addOrRemoveFromFavorites(MovieModel movieModel) async {
    bool wasFavorite = isFavorite(movieModel);
    List<MovieModel> updatedFavorites = wasFavorite
        ? state.favoritesList
              .where((movie) => movie.id != movieModel.id)
              .toList()
        : [...state.favoritesList, movieModel];
    state = state.copyWith(favoritesList: updatedFavorites);
    // if (!isFavorite(movieModel)) {
    //   state.favoritesList.add(movieModel);
    // } else {
    //   state.favoritesList.removeWhere((movie) => movie.id == movieModel.id);
    // }
    //save the updated list to shared preferences or any other storage if needed
    await saveFavorites();
  }

  saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stringList = state.favoritesList
        .map((movie) => json.encode(movie.toJson()))
        .toList();
    await prefs.setStringList(favKey, stringList);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stringList = prefs.getStringList(favKey) ?? [];
    final movies = stringList.map((movie) => MovieModel.fromJson(json.decode(movie))).toList();
    state = state.copyWith(favoritesList: movies);
    }

  void clearFavorites() {
    state = state.copyWith(favoritesList: []);
    saveFavorites();
  }
}
