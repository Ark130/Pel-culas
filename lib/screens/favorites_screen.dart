import 'package:flutter/material.dart';
import 'package:moviesapp/widgets/menu_widget.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritos'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const MenuWidget(),
      body: const Center(
        child: Text('Favoritos'),
      ),
    );
  }
}