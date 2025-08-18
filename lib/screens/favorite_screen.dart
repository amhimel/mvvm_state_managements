import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text('Favorite Movie Screen'),
          actions: [
            IconButton(
              icon:  const Icon(MyAppIcons.iconDelete),
              color: Colors.red,
              onPressed: () {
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
              return Text("data"); //MoviesWidget();

            }
        ),
      );
  }
}
