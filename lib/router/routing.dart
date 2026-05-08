import 'package:go_router/go_router.dart';
import 'package:moviesapp/screens/favorites_screen.dart';
import 'package:moviesapp/screens/home.dart';
import 'package:moviesapp/screens/new_movie_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/newmovie',
      builder: (context, state) => const NewMovieScreen(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
  ],
);