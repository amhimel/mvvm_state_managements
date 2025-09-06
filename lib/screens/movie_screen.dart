import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/models/movie_genres.dart';
import 'package:mvvm_statemanagements/provider/movie/movie_provider.dart';
import 'package:mvvm_statemanagements/repositories/movies_repo.dart';
import 'package:mvvm_statemanagements/screens/favorite_screen.dart';
import 'package:mvvm_statemanagements/services/api_service.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';
import '../enums/theme_enum.dart';
import '../models/movie_model.dart';
import '../provider/theme_provider.dart';
import '../services/init_getit.dart';
import '../services/navigation_service.dart';

class MovieScreen extends /*ConsumerWidget */ StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context /*, WidgetRef ref */) {
    //final themeState = ref.watch(themeProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movie Screen'),
        actions: [
          IconButton(
            icon: const Icon(MyAppIcons.favoriteRound),
            color: Colors.red,
            onPressed: () {
              getIt<NavigationService>().navigate(const FavoriteScreen());
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              final themeState = ref.watch(themeProvider);
              return IconButton(
                icon: Icon(
                  themeState == ThemeEnum.dark
                      ? MyAppIcons.darkMode
                      : MyAppIcons.lightMode,
                ),
                onPressed: () async {
                  await ref
                      .read(themeProvider.notifier)
                      .toggleTheme(); //themeState.toggleTheme();
                },
              );
            },
          ),
        ],
      ),
      body: Consumer(
        builder: (context, WidgetRef ref, child) {
          final movieState = ref.watch(moviesProvider);
          if (movieState.isLoading && movieState.moviesList.isEmpty) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (movieState.fetchMoviesError.isNotEmpty) {
            return const Center(child: Text('An error found'));
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (!movieState.isLoading &&
                  scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent) {
                log('Fetch more movies');
                ref.read(moviesProvider.notifier).getMovies();
                return true;
              }
              return false;
            },
            child: ListView.builder(
              itemCount: movieState.moviesList.length,
              itemBuilder: (context, index) {
                return MoviesWidget(movieModel: movieState.moviesList[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
