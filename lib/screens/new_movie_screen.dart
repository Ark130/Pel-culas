import 'package:flutter/material.dart';
import 'package:moviesapp/widgets/menu_widget.dart';

class NewMovieScreen extends StatelessWidget {
  const NewMovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva Película'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const MenuWidget(),
      body: const Center(
        child: Text('Nueva Película'),
      ),
    );
  }
}