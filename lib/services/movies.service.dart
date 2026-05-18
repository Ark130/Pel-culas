import 'package:moviesapp/models/movie.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<List<Movie>> getMovies() async {
    try {
      final response = await _supabase.from('movies').select();
      return (response as List).map((movie) => Movie.fromJson(movie)).toList();
    } catch (e) {
      print('Error al obtener las películas: $e');
      rethrow;
    }
  }

  Future<void> addMovie({
    required String title,
    required String director,
    required String genre,
    required int releaseDate,
    required String poster,
    required bool status,
    required bool favorite,
    required int duration,
    required String synopsis,
  }) async {
    try {
      await _supabase.from('movies').insert({
        'title': title,
        'director': director,
        'genre': genre,
        'releaseDate': releaseDate,
        'poster': poster,
        'status': status,
        'favorite': favorite,
        'duration': duration,
        'synopsis': synopsis,
      });
    } catch (e) {
      print('Error al agregar la película: $e');
      rethrow;
    }
  }
}