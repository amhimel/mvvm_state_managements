import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/models/movie_genres.dart';
import 'package:mvvm_statemanagements/repositories/movies_repo.dart';
import 'package:mvvm_statemanagements/screens/favorite_screen.dart';
import 'package:mvvm_statemanagements/services/api_service.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';
import '../models/movie_model.dart';
import '../services/init_getit.dart';
import '../services/navigation_service.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text('Popular Movie Screen'),
          actions: [
            IconButton(
              icon:  const Icon(MyAppIcons.favoriteRound),
              color: Colors.red,
              onPressed: () {
                getIt<NavigationService>().navigate(const FavoriteScreen());
                // getIt<NavigationService>().showSnackBar(
                //   'Favorite button pressed',
                // );
                //getIt<NavigationService>().showDialog(FavoriteScreen());
               // Navigator.push(context, MaterialPageRoute(builder: (context) => FavoriteScreen()));
                // Implement search functionality here
              },
            ),
            IconButton(
              icon:  const Icon(MyAppIcons.darkMode),
              onPressed: () async {
                // final List<MovieModel> movies = await getIt<ApiService>().fetchMovies();
                // log('movies: $movies');
                //final List<MovieGenres> genres = await getIt<ApiService>().fetchGenres();
                //final List<MovieGenres> genres = await MoviesRepo(getIt<ApiService>()).fetchGenres();
                final List<MovieGenres> genres = await getIt<MoviesRepo>().fetchGenres();
                log('genres: $genres');
              },
            ),
          ],
        ),
        body: ListView.builder(
          itemCount: 10,
            itemBuilder: (context ,  index){
              return MoviesWidget();

            }
        ),
      );
  }
}
