import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constants/my_app_icons.dart';
import '../models/movie_model.dart';
import '../provider/favorites/favorite_provider.dart';

class FavoriteBtnWidget extends ConsumerWidget {
  const FavoriteBtnWidget( {super.key , required this.movieModel});
  final MovieModel movieModel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //do not do this
    //final favoriteState = ref.read(favoriteProvider);
    //do this instead!
    final favoriteList = ref.watch(
      favoriteProvider.select((state) => state.favoritesList),
    );
    final isFavorite = favoriteList.any((movie) => movie.id == movieModel.id);

    return IconButton(
      icon: Icon(
        isFavorite ? MyAppIcons.favoriteRound : MyAppIcons.favoriteOutlineRound,
        size: 20,
        color: isFavorite ? Colors.red : null,
      ),
      onPressed: () {
        ref.read(favoriteProvider.notifier).addOrRemoveFromFavorites(movieModel);
      },
    );
  }
}
