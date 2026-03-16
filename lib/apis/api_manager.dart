import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movies_model.dart';

class ApiManager {
  static Future<List<MoviesModel>> getAllMovies() async {
    final url = Uri.parse(
      "https://movies-api.accel.li/api/v2/list_movies.json",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("API Response: $data");

        if (data['data'] == null || data['data']['movies'] == null) {
          return [];
        }

        List moviesJson = data['data']['movies'];
        return moviesJson.map((movie) => MoviesModel.fromJson(movie)).toList();
      } else {
        throw Exception(
          "Failed to load movies. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching movies: $e");
      throw Exception("Error fetching movies: $e");
    }
  }

  static Future<List<MoviesModel>> getMoviesByCategory(String type) async {
    final url = Uri.parse(
      "https://movies-api.accel.li/api/v2/list_movies.json?genre=$type",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("API Response: $data");

        if (data['data'] == null || data['data']['movies'] == null) {
          return [];
        }

        List moviesJson = data['data']['movies'];
        return moviesJson.map((movie) => MoviesModel.fromJson(movie)).toList();
      } else {
        throw Exception(
          "Failed to load movies. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching movies: $e");
      throw Exception("Error fetching movies: $e");
    }
  }

  static Future<List<MoviesModel>> searchMovies(String query) async {
    final url = Uri.parse(
      "https://movies-api.accel.li/api/v2/list_movies.json?query_term=$query",
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['data'] == null || data['data']['movies'] == null) {
          return [];
        }
        List moviesJson = data['data']['movies'];
        return moviesJson.map((movie) => MoviesModel.fromJson(movie)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  static Future<MoviesModel> getMovieDetails(int id) async {
    final url = Uri.parse(
      "https://movies-api.accel.li/api/v2/movie_details.json?movie_id=$id&with_images=true&with_cast=true",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print("API Response: $data");

        if (data['data'] == null || data['data']['movie'] == null) {
          throw Exception("Movie not found");
        }

        Map<String, dynamic> movieJson = data['data']['movie'];

        return MoviesModel.fromJson(movieJson);
      } else {
        throw Exception(
          "Failed to load movie. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching movie: $e");

      throw Exception("Error fetching movie: $e");
    }
  }

  static Future<List<MoviesModel>> getMovieSuggestions(int id) async {
    final url = Uri.parse(
      "https://movies-api.accel.li/api/v2/movie_suggestions.json?movie_id=$id",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("API Response: $data");

        if (data['data'] == null || data['data']['movies'] == null) {
          return [];
        }

        List moviesJson = data['data']['movies'];
        return moviesJson.map((movie) => MoviesModel.fromJson(movie)).toList();
      } else {
        throw Exception(
          "Failed to load movies. Status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error fetching movies: $e");
      throw Exception("Error fetching movies: $e");
    }
  }
}
