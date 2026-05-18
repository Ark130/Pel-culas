import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MenuWidget extends StatelessWidget {
  const MenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            curve: Curves.bounceInOut,
            decoration: BoxDecoration(
              color: Colors.blue,
              gradient: LinearGradient(
                colors: [Colors.indigo, Colors.purple[300]!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const PerfilContainer(),
          ),
          MenuItem(
            title: 'Películas',
            icon: Icons.movie,
            route: '/home',
          ),
          MenuItem(
            title: 'Favoritos',
            icon: Icons.favorite,
            route: '/favorites',
          ),
          MenuItem(
            title: 'Nueva Película',
            icon: Icons.movie_filter,
            route: '/newmovie',
          ),
        ],
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final String route;

  const MenuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      splashColor: Colors.purple[100],
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      leading: Icon(icon, color: Colors.indigo),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
    );
  }
}

class PerfilContainer extends StatelessWidget {
  const PerfilContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              'https://cdn.donmai.us/original/ed/07/__manhattan_cafe_umamusume_drawn_by_higeji_higeji404__ed072156153e9edbc7e30561f4b1c009.jpg',
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'User 5',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}