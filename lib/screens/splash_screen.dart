import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/screens/movie_screen.dart';
import 'package:mvvm_statemanagements/services/init_getit.dart';
import 'package:mvvm_statemanagements/services/navigation_service.dart';
import 'package:mvvm_statemanagements/widgets/my_error_widget.dart';
import '../provider/movie/movie_provider.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  //load data here
  Future<void> _loadInitialData(WidgetRef ref) async {
    await Future.microtask(() async {
      //if (!context.mounted) return;
      await ref.read(moviesProvider.notifier).getMovies();
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: FutureBuilder(
        future: _loadInitialData(ref),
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
            if (ref.watch(moviesProvider).genresList.isNotEmpty) {
              log("Genres Length : ${ref.read(moviesProvider).genresList.length}");
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                getIt<NavigationService>().navigateReplace(MovieScreen());
              });
            }
            return MyErrorWidget(
              errorText: "An error occurred.Please try again.",
              retryFunction: () async {
                // Retry logic can be implemented here
                await _loadInitialData(ref);
              },
            );
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              getIt<NavigationService>().navigateReplace(MovieScreen());
            });
            return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
