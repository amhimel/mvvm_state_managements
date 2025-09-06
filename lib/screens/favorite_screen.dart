import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/constants/my_app_colors.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';

import '../provider/favorites/favorite_provider.dart';
import '../provider/theme_provider.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteState = ref.watch(favoriteProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Movie Screen'),
        actions: [
          IconButton(
            icon: const Icon(MyAppIcons.iconDelete),
            color: Colors.red,
            onPressed: () {
              ref.read(favoriteProvider.notifier).clearFavorites();
            },
          ),
          IconButton(
            icon: const Icon(MyAppIcons.darkMode),
            onPressed: () {
              ref
                  .read(themeProvider.notifier)
                  .toggleTheme(); //themeState.toggleTheme();
            },
          ),
        ],
      ),
      body: favoriteState.favoritesList.isEmpty
          ? Center(
              child: Text(
                'No favorite movies added yet.',
                style: TextStyle(color: MyAppColors.textColor, fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favoriteState.favoritesList.length,
              itemBuilder: (context, index) {
                return MoviesWidget(
                  movieModel: favoriteState.favoritesList.reversed
                      .toList()[index],
                );
              },
            ),
    );
  }
}
