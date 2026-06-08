import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../widgets/movie_card.dart';
import 'detail_screen.dart';

// TELA 2 — Apresentada por CAIO SAAB
// Tela de busca: o usuário digita um termo e o app consulta a API REST.
// Tela COM ESTADO (Stateful) — a lista muda conforme a busca.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

// Estado que controla o campo de texto, os resultados e os indicadores de loading
class _SearchScreenState extends State<SearchScreen> {
  final MovieService _service = MovieService();              // Serviço de acesso à API
  final TextEditingController _controller = TextEditingController(); // Controla o campo de texto
  List<Movie> _results = []; // Lista de filmes retornados pela busca
  bool _loading = false;     // Indica se há uma requisição em andamento
  bool _searched = false;    // Indica se o usuário já realizou ao menos uma busca

  // Faz a busca na API com o texto digitado.
  Future<void> _search() async {
    final query = _controller.text.trim(); // Remove espaços extras do início e fim
    if (query.isEmpty) return;             // Não busca se o campo estiver vazio

    setState(() {
      _loading = true;  // Exibe o indicador de carregamento
      _searched = true; // Marca que uma busca foi feita
    });

    try {
      final movies = await _service.searchMovies(query); // Chama a API com o termo digitado
      setState(() => _results = movies); // Atualiza a lista com os resultados
    } catch (e) {
      setState(() => _results = []); // Em caso de erro, esvazia a lista
    } finally {
      setState(() => _loading = false); // Sempre esconde o loading ao terminar
    }
  }

  // Navega para a tela de detalhes passando o filme selecionado
  void _openDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(movie: movie)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF15121F), // Cor de fundo escura
      appBar: AppBar(
        title: Text('Buscar',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1F1B2E), // Cor de fundo da AppBar
        foregroundColor: Colors.white,            // Cor dos ícones e texto da AppBar
      ),
      body: Column(
        children: [
          // Campo de busca com botão de pesquisa embutido
          Padding(
            padding: const EdgeInsets.all(16), // Espaçamento ao redor do campo
            child: TextField(
              controller: _controller,                      // Vincula ao controlador de texto
              style: const TextStyle(color: Colors.white), // Texto digitado em branco
              onSubmitted: (_) => _search(),               // Busca ao pressionar Enter no teclado
              decoration: InputDecoration(
                hintText: 'Digite o nome de um filme...',          // Texto de dica
                hintStyle: const TextStyle(color: Colors.white38), // Cor do texto de dica
                filled: true,                                       // Habilita cor de preenchimento
                fillColor: const Color(0xFF1F1B2E),                // Cor de fundo do campo
                // Ícone de lupa à direita que dispara a busca ao tocar
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search, color: Colors.purpleAccent),
                  onPressed: _search, // Chama _search ao tocar na lupa
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14), // Bordas arredondadas
                  borderSide: BorderSide.none,             // Remove a borda visível
                ),
              ),
            ),
          ),
          // Expanded ocupa todo o espaço restante abaixo do campo de busca
          Expanded(
            // Lógica de exibição com operador ternário encadeado:
            child: _loading
                // 1. Se está carregando: mostra spinner
                ? const Center(
                    child: CircularProgressIndicator(color: Colors.purpleAccent))
                : !_searched
                    // 2. Se ainda não buscou: mostra instrução
                    ? Center(
                        child: Text('Pesquise por um filme acima',
                            style: GoogleFonts.poppins(color: Colors.white54)),
                      )
                    : _results.isEmpty
                        // 3. Se buscou mas não encontrou resultados
                        ? Center(
                            child: Text('Nenhum filme encontrado',
                                style: GoogleFonts.poppins(color: Colors.white54)),
                          )
                        // 4. Se há resultados: exibe a lista de cards
                        : ListView.builder(
                            itemCount: _results.length, // Total de filmes encontrados
                            itemBuilder: (context, index) {
                              final movie = _results[index]; // Filme do índice atual
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6), // Margem ao redor do card
                                child: MovieCard(
                                  movie: movie,                    // Dados do filme
                                  onTap: () => _openDetail(movie), // Navega ao tocar
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
