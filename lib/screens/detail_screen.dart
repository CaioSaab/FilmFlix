import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/movie.dart';
import '../db/database_helper.dart';

// TELA 4 — Apresentada por RICHARD REIEL
// Tela de detalhes: RECEBE um filme como PARÂMETRO (passagem de parâmetros).
// Usa ANIMAÇÃO (Hero na imagem + AnimatedContainer no botão de favorito)
// e grava/remove o filme no BANCO DE DADOS LOCAL.
// Tela COM ESTADO (Stateful).
class DetailScreen extends StatefulWidget {
  final Movie movie; // PARÂMETRO recebido da tela anterior

  const DetailScreen({super.key, required this.movie}); // Construtor exige o filme

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

// Estado que controla se o filme está ou não favoritado
class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false; // Estado local: true se o filme está nos favoritos

  @override
  void initState() {
    super.initState();   // Chama o initState do widget pai (obrigatório)
    _checkFavorite();    // Verifica no banco se o filme já é favorito ao abrir a tela
  }

  // Verifica no banco se o filme já é favorito.
  Future<void> _checkFavorite() async {
    final fav = await DatabaseHelper.instance.isFavorite(widget.movie.id); // Consulta o banco
    setState(() => _isFavorite = fav); // Atualiza o estado com o resultado
  }

  // Adiciona ou remove dos favoritos no banco local.
  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await DatabaseHelper.instance.removeFavorite(widget.movie.id); // Remove do banco
    } else {
      await DatabaseHelper.instance.addFavorite(widget.movie); // Adiciona ao banco
    }
    setState(() => _isFavorite = !_isFavorite); // Inverte o estado localmente

    // Exibe uma mensagem temporária (SnackBar) informando a ação realizada
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite
            ? 'Adicionado aos favoritos!'  // Mensagem quando adicionou
            : 'Removido dos favoritos.'),  // Mensagem quando removeu
        duration: const Duration(seconds: 1), // SnackBar some após 1 segundo
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie; // Atalho para acessar o filme recebido por parâmetro
    return Scaffold(
      backgroundColor: const Color(0xFF15121F), // Cor de fundo escura
      appBar: AppBar(
        title: Text(movie.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,     // "..." se o título for longo demais
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1F1B2E), // Cor de fundo da AppBar
        foregroundColor: Colors.white,            // Cor dos ícones e texto da AppBar
      ),
      // SingleChildScrollView permite rolar caso o conteúdo ultrapasse a tela
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Alinha conteúdo à esquerda
          children: [
            // ANIMAÇÃO Hero: a imagem "voa" do card para esta tela.
            // A tag deve ser idêntica à usada no MovieCard para a animação funcionar.
            Center(
              child: Hero(
                tag: 'poster-${movie.id}', // Tag única igual à do MovieCard
                child: ClipRRect(
                  // Bordas arredondadas apenas na parte inferior da imagem
                  borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(20)),
                  child: Image.network(
                    movie.fullPosterUrl, // URL completa do pôster
                    height: 380,         // Altura grande para destaque na tela de detalhes
                    fit: BoxFit.cover,   // Preenche sem distorcer
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16), // Espaçamento ao redor do conteúdo textual
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título do filme em destaque
                  Text(movie.title,
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8), // Espaço entre título e informações
                  // Linha com nota e data de lançamento
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber), // Estrela dourada
                      const SizedBox(width: 4),
                      // Nota formatada com 1 casa decimal e sufixo "/ 10"
                      Text('${movie.voteAverage.toStringAsFixed(1)} / 10',
                          style: GoogleFonts.poppins(color: Colors.white70)),
                      const SizedBox(width: 16),
                      const Icon(Icons.calendar_today,
                          color: Colors.white54, size: 16), // Ícone de calendário
                      const SizedBox(width: 4),
                      // Data de lançamento ou texto padrão se não disponível
                      Text(
                          movie.releaseDate.isNotEmpty
                              ? movie.releaseDate
                              : 'Data desconhecida',
                          style: GoogleFonts.poppins(color: Colors.white54)),
                    ],
                  ),
                  const SizedBox(height: 20), // Espaço antes do botão de favoritar

                  // Botão de favoritar com ANIMAÇÃO (AnimatedContainer).
                  // O gradiente e o ícone mudam animadamente ao favoritar/desfavoritar.
                  GestureDetector(
                    onTap: _toggleFavorite, // Chama o método de alternar favorito
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300), // Duração da animação
                      curve: Curves.easeInOut, // Curva suave de aceleração/desaceleração
                      width: double.infinity,  // Ocupa toda a largura disponível
                      padding: const EdgeInsets.symmetric(vertical: 14), // Altura interna
                      decoration: BoxDecoration(
                        // Gradiente muda conforme o estado do favorito
                        gradient: LinearGradient(
                          colors: _isFavorite
                              ? [Colors.pink, Colors.redAccent]           // Favoritado: tons de rosa/vermelho
                              : [const Color(0xFF7B2FF7), const Color(0xFFF107A3)], // Normal: roxo-rosa
                        ),
                        borderRadius: BorderRadius.circular(14), // Bordas arredondadas
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, // Centraliza horizontalmente
                        children: [
                          // Ícone muda entre coração cheio e vazio
                          Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 8),
                          // Texto do botão muda conforme o estado
                          Text(
                            _isFavorite
                                ? 'Remover dos favoritos'
                                : 'Adicionar aos favoritos',
                            style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.w600), // Semi-negrito
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24), // Espaço antes da sinopse
                  // Título da seção de sinopse
                  Text('Sinopse',
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  // Texto da sinopse ou mensagem padrão se não disponível
                  Text(
                    movie.overview.isNotEmpty
                        ? movie.overview
                        : 'Sinopse não disponível.',
                    style: GoogleFonts.poppins(
                        color: Colors.white70,
                        height: 1.5), // Espaçamento entre linhas de 1.5x
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
