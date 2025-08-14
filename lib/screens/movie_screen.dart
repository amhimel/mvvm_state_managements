import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/screens/favorite_screen.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';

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
              onPressed: () {
                // Implement settings functionality here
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
