class Movie {
  final int? id;
  final String? created_at;
  final String title;
  final String director;
  final String genre;
  final int releaseDate;
  final String poster;
  final bool status;
  final bool favorite;
  final int duration;
  final String? synopsis;
 
  Movie({
    this.id,
    this.created_at,
    required this.title,
    required this.director,
    required this.genre,
    required this.releaseDate,
    required this.poster,
    required this.status,
    required this.favorite,
    required this.duration,
    this.synopsis,
  });
 
  factory Movie.fromJson(Map<String, dynamic> json) {
    print('Movie raw JSON: $json');
    return Movie(
      id: json['id'] as int?,
      created_at: json['created_at'] != null ? json['created_at'] as String : null,
      // Si json['title'] es nulo, asigna un texto vacío ''
      title: json['title'] as String? ?? 'Sin título',
      director: json['director'] as String? ?? 'Desconocido',
      genre: json['genre'] as String? ?? 'Desconocido',
      // Si el entero es nulo, asignamos 0 por defecto
      releaseDate: json['release_date'] as int? ?? 0,
      poster: json['poster'] as String? ?? '',
      // Si el booleano es nulo, asignamos false por defecto
      status: json['status'] as bool? ?? false,
      favorite: json['favorite'] as bool? ?? false,
      duration: json['duration'] as int? ?? 0,
      synopsis: json['synopsis'] as String?,
    );
  }
 
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (created_at != null) 'created_at': created_at!,
      'title': title,
      'director': director,
      'genre': genre,
      'release_date': releaseDate,
      'poster': poster,
      'status': status,
      'favorite': favorite,
      'duration': duration,
      'synopsis': synopsis,
    };
  }
 
 
  }