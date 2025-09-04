import 'package:flutter/material.dart';
import '../constants/my_app_icons.dart';

class FavoriteBtnWidget extends StatelessWidget {
  const FavoriteBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(MyAppIcons.favoriteOutlineRound, size: 20),
      onPressed: () {
        // Implement search functionality here
      },
    );
  }
}
