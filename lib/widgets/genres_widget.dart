import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mvvm_statemanagements/constants/my_app_constants.dart';
import 'package:mvvm_statemanagements/models/movie_genres.dart';
import 'package:mvvm_statemanagements/models/movie_model.dart';
import 'package:mvvm_statemanagements/utils/genre_utils.dart';

class GenresListWidget extends ConsumerWidget {
  const GenresListWidget({super.key, required this.movieModel});
  final MovieModel movieModel;

  @override
  Widget build(BuildContext context , WidgetRef ref) {
    List<MovieGenres> movieGenres = GenreUtils.movieGenresNames(
        movieModel.genreIds!, ref);
    return Wrap(
      children: List.generate(
        movieGenres.length,
        (index) => chipWidget(
          genresName: movieGenres[index].name,
          context: context,
        ),
      ),
    );
  }

  Widget chipWidget({
    required String genresName,
    required BuildContext context,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Theme.of(context).colorScheme.surface.withOpacity(0.2),
          border: BoxBorder.all(color: Theme.of(context).colorScheme.surface),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(
            genresName,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
