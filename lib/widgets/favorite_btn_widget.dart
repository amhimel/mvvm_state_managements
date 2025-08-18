import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/models/movie_model.dart';
import '../constants/my_app_icons.dart';

class FavoriteBtnWidget extends StatelessWidget {
  const FavoriteBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        MyAppIcons.favoriteOutlineRound,
        size: 20,
        //color: isFavorite ? Colors.red : null,
      ),
      onPressed: () {
        // Implement search functionality here
      },
    );
  }
}

