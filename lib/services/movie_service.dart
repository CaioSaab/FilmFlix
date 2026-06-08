import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

// Serviço responsável pelo acesso à API REST (TMDB).
// Aqui ficam as chamadas HTTP que buscam os filmes.
class MovieService {
  // Chave de API pública de demonstração do TMDB.
  // Em produção, NÃO se deixa a chave no código — seria usada uma variável de ambiente.
  static const String _apiKey = '8265bd1679663a7ea12ac168da84d2e8';
  // URL base de todas as requisições ao TMDB
  static const String _baseUrl = 'https://api.themoviedb.org/3';

  // Busca os filmes mais populares (usado na tela inicial).
  Future<List<Movie>> getPopularMovies() async {
    // Monta a URL com a chave de API, idioma português e página 1
    final url = Uri.parse(
      '$_baseUrl/movie/popular?api_key=$_apiKey&language=pt-BR&page=1',
    );
    final response = await http.get(url); // Faz a requisição GET à API

    if (response.statusCode == 200) { // Verifica se a resposta foi bem-sucedida
      final data = json.decode(response.body); // Decodifica o corpo JSON da resposta
      final List results = data['results'];     // Extrai a lista de filmes do JSON
      return results.map((json) => Movie.fromJson(json)).toList(); // Converte cada item em Movie
    } else {
      throw Exception('Erro ao carregar filmes populares'); // Lança erro se a API falhar
    }
  }

  // Busca filmes por um termo digitado pelo usuário (tela de busca).
  Future<List<Movie>> searchMovies(String query) async {
    // Monta a URL incluindo o termo de busca digitado pelo usuário
    final url = Uri.parse(
      '$_baseUrl/search/movie?api_key=$_apiKey&language=pt-BR&query=$query',
    );
    final response = await http.get(url); // Faz a requisição GET à API

    if (response.statusCode == 200) { // Verifica se a resposta foi bem-sucedida
      final data = json.decode(response.body); // Decodifica o corpo JSON
      final List results = data['results'];     // Extrai a lista de resultados
      return results.map((json) => Movie.fromJson(json)).toList(); // Converte em lista de Movie
    } else {
      throw Exception('Erro ao buscar filmes'); // Lança erro se a busca falhar
    }
  }
}
