import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/theme_data.dart';
import 'package:mvvm_statemanagements/provider/movie_provider.dart';
import 'package:mvvm_statemanagements/provider/theme_provider.dart';
import 'package:mvvm_statemanagements/screens/favorite_screen.dart';
import 'package:provider/provider.dart';
import '../constants/my_app_icons.dart';
import '../services/init_getit.dart';
import '../services/navigation_service.dart';
import '../widgets/movie_widgets.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});


  @override
  Widget build(BuildContext context) {
    log('Build Rebuild');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movie Screen'),
        actions: [
          IconButton(
            icon: const Icon(MyAppIcons.favoriteRound),
            color: Colors.red,
            onPressed: () {
              log('Navigate to Favorite Screen');
              getIt<NavigationService>().navigate(FavoriteScreen());

            },
          ),
          Consumer(
            builder: (context, ThemeProvider themeProvider, child) {
              log('Button Build Rebuild');
              return IconButton(
                icon: themeProvider.themeData == MyAppTheme.darkTheme
                    ? Icon(MyAppIcons.darkMode)
                    : Icon(MyAppIcons.lightMode),
                onPressed: () async {
                  log('Theme toggled');
                  await themeProvider.toggleTheme();
                  log('Theme after toggle: ${themeProvider.themeData}');
                },
              );
            },
          ),
        ],
      ),
      body: Consumer(
        builder: (context, MoviesProvider movieProvider, child) {
          if (movieProvider.isLoading && movieProvider.moviesList.isEmpty) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (movieProvider.fetchMoviesError.isNotEmpty) {
            return const Center(child: Text('An error found'));
          }
          return NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (!movieProvider.isLoading &&
                  scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent) {
                log('Fetch more movies');
                movieProvider.getMovies();
                return true;
              }
              return false;
            },
            child: ListView.builder(
              itemCount: movieProvider.moviesList.length,
              itemBuilder: (context, index) {
                return ChangeNotifierProvider.value(
                  value: movieProvider.moviesList[index],
                  child: MoviesWidget(
                    //movieModel: movieProvider.movieList[index],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
