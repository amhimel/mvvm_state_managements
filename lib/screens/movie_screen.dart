import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:mvvm_statemanagements/constants/my_app_icons.dart';
import 'package:mvvm_statemanagements/models/movie_genres.dart';
import 'package:mvvm_statemanagements/repositories/movies_repo.dart';
import 'package:mvvm_statemanagements/screens/favorite_screen.dart';
import 'package:mvvm_statemanagements/services/api_service.dart';
import 'package:mvvm_statemanagements/widgets/movie_widgets.dart';
import '../models/movie_model.dart';
import '../services/init_getit.dart';
import '../services/navigation_service.dart';

class MovieScreen extends StatefulWidget {
  const MovieScreen({super.key});


  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  final List<MovieModel> _movies = [];
  int _currentPage = 1;
  bool _isFetching = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchMovies();
    // Initialize the scroll controller and add a listener
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent &&
        !_isFetching) {
      _fetchMovies();
    }
  }

  Future<void> _fetchMovies() async {
    if (_isFetching) return;
    setState(() {
      _isFetching = true;
    });
    try {
      final List<MovieModel> movies = await getIt<MoviesRepo>().fetchMovies(
        page: _currentPage,
      );
      if (movies.isNotEmpty) {
        setState(() {
          _movies.addAll(movies);
          _currentPage++;
        });
      }
      // setState(() {
      //   _isFetching = false;
      // });
      log('Fetched movies: ${movies.length}, Current page: $_currentPage');
    } catch (error) {
      getIt<NavigationService>().showSnackBar('Error fetching movies: $error');
      log('Error fetching movies: $error');
    } finally {
      setState(() {
        _isFetching = false;
      });
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Popular Movie Screen'),
        actions: [
          IconButton(
            icon: const Icon(MyAppIcons.favoriteRound),
            color: Colors.red,
            onPressed: () {
              //getIt<NavigationService>().navigate(FavoriteScreen(movieModel: ,));
              // getIt<NavigationService>().showSnackBar(
              //   'Favorite button pressed',
              // );
              //getIt<NavigationService>().showDialog(FavoriteScreen());
              // Navigator.push(context, MaterialPageRoute(builder: (context) => FavoriteScreen()));
              // Implement search functionality here
            },
          ),
          IconButton(
            icon: const Icon(MyAppIcons.darkMode),
            onPressed: () async {
              // final List<MovieModel> movies = await getIt<ApiService>().fetchMovies();
              // log('movies: $movies');
              //final List<MovieGenres> genres = await getIt<ApiService>().fetchGenres();
              //final List<MovieGenres> genres = await MoviesRepo(getIt<ApiService>()).fetchGenres();
              final List<MovieGenres> genres = await getIt<MoviesRepo>()
                  .fetchGenres();
              log('genres: $genres');
            },
          ),
        ],
      ),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: _movies.length + (_isFetching ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < _movies.length) {
            return MoviesWidget(movieModel: _movies[index],);
          } else {
            return Center(child: const CircularProgressIndicator.adaptive());
          }
        },
      ),
    );
  }
}
