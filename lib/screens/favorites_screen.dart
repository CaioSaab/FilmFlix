import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/movie.dart';
import '../db/database_helper.dart';
import '../widgets/movie_card.dart';
import 'detail_screen.dart';

// TELA 3 — Apresentada por EDUARDO ROBERTO
// Tela de favoritos: lê os filmes salvos no BANCO DE DADOS LOCAL (sqflite).
// Tela COM ESTADO (Stateful) — recarrega a lista ao voltar para ela.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

// Estado que controla a lista de favoritos e o indicador de carregamento
class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Movie> _favorites = []; // Lista de filmes favoritos carregados do banco
  bool _loading = true;        // Indica se está buscando dados no banco

  @override
  void initState() {
    super.initState();      // Chama o initState do widget pai (obrigatório)
    _loadFavorites();       // Carrega os favoritos assim que a tela é criada
  }

  // Busca todos os favoritos no banco de dados local.
  Future<void> _loadFavorites() async {
    setState(() => _loading = true); // Exibe o indicador de carregamento
    final favs = await DatabaseHelper.instance.getFavorites(); // Consulta o banco local
    setState(() {
      _favorites = favs;   // Atualiza a lista com os filmes do banco
      _loading = false;    // Esconde o indicador de carregamento
    });
  }

  // Abre detalhes e, ao retornar, recarrega (pode ter desfavoritado lá).
  void _openDetail(Movie movie) async {
    // Aguarda o retorno da tela de detalhes antes de recarregar
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movie: movie)),
    );
    _loadFavorites(); // Recarrega a lista pois o usuário pode ter removido o favorito
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF15121F), // Cor de fundo escura
      appBar: AppBar(
        title: Text('Favoritos',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1F1B2E), // Cor de fundo da AppBar
        foregroundColor: Colors.white,            // Cor dos ícones e texto da AppBar
        actions: [
          // Botão de atualizar manualmente a lista de favoritos
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadFavorites, // Recarrega do banco ao tocar
          ),
        ],
      ),
      // Lógica de exibição com operador ternário encadeado:
      body: _loading
          // 1. Se está carregando: mostra spinner centralizado
          ? const Center(
              child: CircularProgressIndicator(color: Colors.purpleAccent))
          : _favorites.isEmpty
              // 2. Se não há favoritos: exibe ícone e mensagem de lista vazia
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // Centraliza verticalmente
                    children: [
                      const Icon(Icons.favorite_border,
                          color: Colors.white38, size: 64), // Ícone de coração vazio
                      const SizedBox(height: 12),
                      Text('Nenhum filme favoritado ainda',
                          style: GoogleFonts.poppins(color: Colors.white54)),
                    ],
                  ),
                )
              // 3. Se há favoritos: exibe a lista de cards
              : ListView.builder(
                  itemCount: _favorites.length, // Total de filmes favoritos
                  itemBuilder: (context, index) {
                    final movie = _favorites[index]; // Filme do índice atual
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6), // Margem ao redor do card
                      child: MovieCard(
                        movie: movie,                    // Dados do filme favorito
                        onTap: () => _openDetail(movie), // Navega ao tocar
                      ),
                    );
                  },
                ),
    );
  }
}
