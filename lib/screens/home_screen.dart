import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../widgets/movie_card.dart';
import '../widgets/app_drawer.dart';
import 'detail_screen.dart';

// TELA 1 — Apresentada por FELIPE BRAZ
// Tela inicial: mostra um CarouselSlider em destaque (biblioteca do pub.dev)
// e a lista de filmes populares vindos da API REST.
// É uma tela COM ESTADO (Stateful).

// Widget com estado pois precisa atualizar a UI quando os dados da API chegam
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key}); // Construtor com chave única para o widget

  @override
  // Cria o objeto de estado associado a este widget
  State<HomeScreen> createState() => _HomeScreenState();
}

// Classe de estado privada que controla a lógica e dados da HomeScreen
class _HomeScreenState extends State<HomeScreen> {
  // Instância do serviço responsável por buscar filmes na API
  final MovieService _service = MovieService();
  // Future que vai conter a lista de filmes (resultado assíncrono da API)
  late Future<List<Movie>> _moviesFuture;

  @override
  void initState() {
    super.initState(); // Chama o initState do widget pai (obrigatório)
    // Carrega os filmes populares assim que a tela é criada.
    _moviesFuture = _service.getPopularMovies(); // Dispara a requisição à API
  }

  // Navega para a tela de detalhes PASSANDO O FILME como parâmetro.
  void _openDetail(Movie movie) {
    Navigator.push( // Empurra uma nova tela na pilha de navegação
      context,
      // Define a rota como a tela de detalhes passando o filme selecionado
      MaterialPageRoute(builder: (_) => DetailScreen(movie: movie)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Estrutura básica de tela com appBar, body e drawer
      backgroundColor: const Color(0xFF15121F), // Cor de fundo escura (roxo-escuro)
      drawer: const AppDrawer(), // Drawer (menu lateral)
      appBar: AppBar(
        // Título do app com fonte Poppins em negrito
        title: Text('FilmFlix',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1F1B2E), // Cor de fundo da AppBar
        foregroundColor: Colors.white, // Cor do texto e ícones da AppBar
      ),
      // FutureBuilder reconstrói a UI automaticamente quando o Future completa
      body: FutureBuilder<List<Movie>>(
        future: _moviesFuture, // Future que será monitorado
        builder: (context, snapshot) {
          // Enquanto aguarda resposta da API, exibe indicador de carregamento
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.purpleAccent)); // Spinner roxo centralizado
          }
          // Se ocorreu algum erro na requisição, exibe mensagem ao usuário
          if (snapshot.hasError) {
            return Center(
              child: Text('Erro ao carregar filmes',
                  style: GoogleFonts.poppins(color: Colors.white)), // Texto branco centralizado
            );
          }

          // Extrai a lista de filmes do snapshot (com ! pois já validamos que não tem erro)
          final movies = snapshot.data!;
          // Pega apenas os 5 primeiros filmes para exibir no carrossel de destaques
          final destaques = movies.take(5).toList();

          // ListView permite rolagem vertical de todos os elementos da tela
          return ListView(
            children: [
              const SizedBox(height: 12), // Espaço vertical de 12px
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16), // Margem lateral de 16px
                child: Text('Em destaque',
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)), // Título da seção de destaques
              ),
              const SizedBox(height: 12), // Espaço vertical de 12px

              // CARROSSEL (biblioteca carousel_slider do pub.dev)
              CarouselSlider(
                options: CarouselOptions(
                  height: 220,              // Altura do carrossel em pixels
                  autoPlay: true,           // Passa os slides automaticamente
                  enlargeCenterPage: true,  // Destaca o slide central com zoom
                  viewportFraction: 0.7,    // Cada slide ocupa 70% da largura
                ),
                // Transforma cada filme dos destaques em um item do carrossel
                items: destaques.map((movie) {
                  return GestureDetector(
                    onTap: () => _openDetail(movie), // Abre detalhes ao tocar no slide
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16), // Bordas arredondadas de 16px
                      child: Stack(
                        fit: StackFit.expand, // Filhos expandem para preencher o Stack
                        children: [
                          // Imagem do poster do filme carregada da internet
                          Image.network(movie.fullPosterUrl, fit: BoxFit.cover),
                          Positioned(
                            bottom: 0, // Alinha na parte inferior do Stack
                            left: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(8), // Espaçamento interno de 8px
                              color: Colors.black54, // Fundo semi-transparente escuro
                              child: Text(
                                movie.title, // Título do filme
                                maxLines: 1, // Limita a uma linha
                                overflow: TextOverflow.ellipsis, // Adiciona "..." se texto for longo
                                style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600), // Texto branco em semi-negrito
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(), // Converte o Iterable mapeado em List
              ),

              const SizedBox(height: 20), // Espaço vertical de 20px entre seções
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16), // Margem lateral de 16px
                child: Text('Populares',
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)), // Título da seção de populares
              ),
              const SizedBox(height: 8), // Espaço vertical de 8px

              // Lista usando o componente MovieCard (arquivo separado).
              // O spread (...) insere cada Padding como item direto do ListView
              ...movies.map((movie) => Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6), // Margem ao redor do card
                    child: MovieCard(
                      movie: movie, // Passa o objeto filme para o card
                      onTap: () => _openDetail(movie), // Abre detalhes ao tocar no card
                    ),
                  )),
            ],
          );
        },
      ),
    );
  }
}
