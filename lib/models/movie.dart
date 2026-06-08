// Modelo que representa um Filme.
// Usado tanto pela API (TMDB) quanto pelo banco de dados local (favoritos).
class Movie {
  final int id;            // Identificador único do filme (vindo da API)
  final String title;      // Título do filme
  final String overview;   // Sinopse/descrição do filme
  final String posterPath; // Caminho parcial da imagem do pôster (ex: /abc.jpg)
  final double voteAverage; // Nota média dos usuários (0.0 a 10.0)
  final String releaseDate; // Data de lançamento no formato YYYY-MM-DD

  // Construtor com todos os campos obrigatórios
  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.voteAverage,
    required this.releaseDate,
  });

  // Converte o JSON vindo da API REST do TMDB em um objeto Movie.
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,                              // Usa 0 se o campo vier nulo
      title: json['title'] ?? 'Sem título',             // Texto padrão se vier nulo
      overview: json['overview'] ?? 'Sem descrição disponível.', // Texto padrão
      posterPath: json['poster_path'] ?? '',            // String vazia se não houver pôster
      voteAverage: (json['vote_average'] ?? 0).toDouble(), // Converte para double
      releaseDate: json['release_date'] ?? '',          // String vazia se não houver data
    );
  }

  // Converte o objeto em Map para salvar no banco de dados local (sqflite).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'overview': overview,
      'posterPath': posterPath,
      'voteAverage': voteAverage,
      'releaseDate': releaseDate,
    };
  }

  // Reconstrói o objeto a partir de um Map vindo do banco de dados.
  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'],
      title: map['title'],
      overview: map['overview'],
      posterPath: map['posterPath'],
      voteAverage: map['voteAverage'],
      releaseDate: map['releaseDate'],
    );
  }

  // Monta a URL completa da imagem do pôster.
  // Se posterPath estiver vazio, retorna uma imagem placeholder.
  String get fullPosterUrl => posterPath.isNotEmpty
      ? 'https://image.tmdb.org/t/p/w500$posterPath'
      : 'https://via.placeholder.com/500x750?text=Sem+Imagem';
}
