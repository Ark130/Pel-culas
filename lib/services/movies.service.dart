import 'package:moviesapp/models/movie.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Obtener todas las películas
  Future<List<Movie>> getMovies() async {
    try {
      final response = await _supabase.from('movies').select();
      return (response as List).map((movie) => Movie.fromJson(movie)).toList();
    } catch (e) {
      print('Error al obtener las películas: $e');
      rethrow;
    }
  }
}