import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/my_app_constants.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/models/movie_model.dart';
import 'package:mvvm_statemanagements/widgets/favorite_btn_widget.dart';
import 'package:mvvm_statemanagements/widgets/genres_widget.dart';
import '../screens/movie_detail_screen.dart';
import '../services/init_getit.dart';
import '../services/navigation_service.dart';
import 'cached_image.dart';

class MoviesWidget extends StatelessWidget {
  const MoviesWidget({
    super.key,
    //required this.movieModel
  });

  //final MovieModel movieModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(12.0),
          onTap: () {
            // TODO: Navigate To The Movie Details Screen
            getIt<NavigationService>().navigate(
              MovieDetailScreen(
                  //movieModel: movieModel
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IntrinsicWidth(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  //image border radius implementation
                  ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: CachedImageWidget(
                        imageUrl: MyAppConstants.myImageUrl,//'${MyAppConstants.imagePath}${movieModel.backdropPath!}',
                        width: 100,
                        height: 150,
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) => const Icon(
                          MyAppIcons.iconError,
                          size: 50,
                          color: Colors.red,
                        ),
                      ),
                    ),

                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "movieModel.title!",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            SizedBox(width: 5),
                            Text("8/10"
                                //"${movieModel.voteAverage?.toStringAsFixed(1)}/10"
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // TODO: Add the genres widget
                        GenresListWidget(
                          //movieModel: movieModel,
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(
                              MyAppIcons.iconWatchLaterOutlined,
                              size: 20,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              //movieModel.releaseDate!,
                              '',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            FavoriteBtnWidget(
                              //movieModel: movieModel,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
