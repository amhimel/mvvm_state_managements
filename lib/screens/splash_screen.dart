import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/provider/favorite_provider.dart';
import 'package:mvvm_statemanagements/provider/movie_provider.dart';
import 'package:mvvm_statemanagements/repositories/movies_repo.dart';
import 'package:mvvm_statemanagements/screens/movie_screen.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';
import 'package:mvvm_statemanagements/widgets/my_error_widget.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  Future<void> _loadInitialData(BuildContext context) async {
    await Future.microtask(() async {
      if (!context.mounted) return;
      final movieProvider = Provider.of<MoviesProvider>(context, listen: false);
      await movieProvider.getMovies();

      if (!context.mounted) return;
      final favProvider = Provider.of<FavoriteProvider>(context, listen: false);
      await favProvider.loadFavorites();

    });
  }

  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MoviesProvider>(context,listen: false);
    return Scaffold(
      body: FutureBuilder(
        future: _loadInitialData(context),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Waiting..."),
                  SizedBox(height: 20),
                  CircularProgressIndicator.adaptive(),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            if (movieProvider.genresList.isNotEmpty) {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                // This ensures that the context is fully built before accessing it
                getIt<NavigationService>().navigateReplace(MovieScreen());
              });
            }
            return Provider.of<MoviesProvider>(context, listen: true).isLoading
                ? Center(child: CircularProgressIndicator.adaptive())
                : MyErrorWidget(
                    errorText: "An error occurred.Please try again.",
                    retryFunction: () async {
                      // Retry logic can be implemented here
                      await _loadInitialData(context);
                    },
                  );
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              // This ensures that the context is fully built before accessing it
              getIt<NavigationService>().navigateReplace(MovieScreen());
            });
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
