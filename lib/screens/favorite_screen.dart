import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/provider/favorite_provider.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';
import 'package:provider/provider.dart';

import '../constants/theme_data.dart';
import '../provider/theme_provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Movies'),
        actions: [
          IconButton(
            icon: const Icon(MyAppIcons.iconDelete),
            color: Colors.red,
            onPressed: () {
              favoriteProvider.clearFavorites();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Favorites cleared')),
              );
            },
          ),
          Consumer(
            builder: (context, ThemeProvider themeProvider, child) {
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
      body: favoriteProvider.favoriteMoviesList.isEmpty
          ? Center(
              child: Text(
                'No favorite movies found',
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold, color: Colors.grey[550]),
              ),
            )
          : ListView.builder(
              itemCount: favoriteProvider.favoriteMoviesList.length,
              itemBuilder: (context, index) {
                return ChangeNotifierProvider.value(
                  value: favoriteProvider.favoriteMoviesList.reversed
                      .toList()[index],
                  child: MoviesWidget(),
                );
              },
            ),
    );
  }
}
