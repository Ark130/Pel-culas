import 'package:flutter/material.dart';
import 'package:moviesapp/models/movie.dart';
import 'package:moviesapp/services/movies.service.dart';
import 'package:moviesapp/widgets/menu_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final SupabaseService _supabaseService = SupabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Peliculapp')),
      drawer: const MenuWidget(),
      body: FutureBuilder<List<Movie>>(
        future: _supabaseService.getMovies(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error al cargar las películas: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No se encontraron películas'));
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final movie = snapshot.data![index];
              return ListTile(
                leading: Image.network(movie.poster, width: 50, height: 75, fit: BoxFit.cover),
                title: Text(movie.title),
                subtitle: Text('${movie.director} - ${movie.genre}'),
              );
            },
          );
        },
      ),
    );
  }
}