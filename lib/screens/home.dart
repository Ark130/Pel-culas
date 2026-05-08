import 'package:flutter/material.dart';
import 'package:moviesapp/widgets/menu_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies App'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const MenuWidget(),
      body: const Center(
        child: Text('Contenido principal'),
      ),
    );
  }
}