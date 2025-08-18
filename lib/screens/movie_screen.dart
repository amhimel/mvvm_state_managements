import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/theme_data.dart';
import 'package:mvvm_statemanagements/provider/theme_provider.dart';
import 'package:provider/provider.dart';
import '../constants/my_app_icons.dart';
import '../models/movie_genres.dart';
import '../repositories/movies_repo.dart';
import '../services/init_getit.dart';
import '../widgets/movie_widgets.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final themeProvider = Provider.of<ThemeProvider>(context);
    log('Build Rebuild');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movie Screen'),
        actions: [
          IconButton(
            icon: const Icon(MyAppIcons.favoriteRound),
            color: Colors.red,
            onPressed: () {},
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
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return MoviesWidget();
        },
      ),
    );
  }
}
