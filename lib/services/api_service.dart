import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:mvvm_statemanagements/models/movie_genres.dart';
import 'package:mvvm_statemanagements/models/movie_model.dart';
import '../constants/api_constants.dart';

class ApiService {

  Future<List<MovieModel>> fetchMovies({int page = 1}) async {
    final url = Uri.parse(
      "${ApiConstants.baseUrl}/movie/popular?language=en-US&page=$page",
    );
    final response = await http.get(
      url,
      headers: ApiConstants.headers,
    );
    if (response.statusCode == 200) {
      // Handle successful response
      final data = jsonDecode(response.body);
      return List.from(data['results'])
          .map((elements) => MovieModel.fromJson(elements))
          .toList();
      // If you want to return a single MovieModel, you can modify this accordingly.
      debugPrint("Movies fetched successfully: $data");
    } else {
      // Handle error response
      debugPrint("Failed to fetch movies: ${response.statusCode}");
      throw Exception("Failed to load movies");
    }
  }
  Future<List<MovieGenres>> fetchGenres() async {
    final url = Uri.parse(
      "${ApiConstants.baseUrl}/genre/movie/list?language=en",
    );
    final response = await http.get(
      url,
      headers: ApiConstants.headers,
    );
    if (response.statusCode == 200) {
      // Handle successful response
      final data = jsonDecode(response.body);
      return List.from(data['genres'])
          .map((elements) => MovieGenres.fromJson(elements))
          .toList();
      // If you want to return a single MovieModel, you can modify this accordingly.
      debugPrint("Movies fetched successfully: $data");
    } else {
      // Handle error response
      debugPrint("Failed to fetch movie genres: ${response.statusCode}");
      throw Exception("Failed to load movie genres");
    }
  }
}
