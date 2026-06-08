import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/movie.dart';

// COMPONENTE REUTILIZÁVEL em arquivo separado, recebe PARÂMETROS.
// Mostra um filme em formato de card. Usado nas telas de início, busca e favoritos.
class MovieCard extends StatelessWidget {
  final Movie movie;          // parâmetro: o filme a exibir
  final VoidCallback onTap;   // parâmetro: ação ao tocar no card

  // Construtor exige que os dois parâmetros sejam fornecidos
  const MovieCard({
    super.key,
    required this.movie,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1F1B2E),  // Cor de fundo do card (roxo-escuro)
      clipBehavior: Clip.antiAlias,    // Garante que os filhos não ultrapassem as bordas arredondadas
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)), // Bordas arredondadas
      child: InkWell(
        onTap: onTap, // Chama o callback passado por parâmetro ao tocar
        child: Row(
          children: [
            // Hero: animação de transição da imagem entre telas (requisito de animação).
            // A tag deve ser única por filme para que a animação funcione corretamente.
            Hero(
              tag: 'poster-${movie.id}', // Tag única usando o id do filme
              child: Image.network(
                movie.fullPosterUrl, // URL completa do pôster montada pelo getter do model
                width: 90,           // Largura fixa da imagem no card
                height: 130,         // Altura fixa da imagem no card
                fit: BoxFit.cover,   // Preenche o espaço sem distorcer
                // Widget exibido se a imagem falhar ao carregar
                errorBuilder: (_, __, ___) => Container(
                  width: 90,
                  height: 130,
                  color: Colors.grey, // Fundo cinza quando a imagem falha
                  child: const Icon(Icons.movie, color: Colors.white), // Ícone de filme
                ),
              ),
            ),
            // Expanded ocupa todo o espaço horizontal restante após a imagem
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12), // Espaçamento interno de 12px
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // Alinha textos à esquerda
                  mainAxisAlignment: MainAxisAlignment.center,  // Centraliza verticalmente
                  children: [
                    // Título do filme — limitado a 2 linhas com reticências
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis, // "..." se o título for muito longo
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600, // Semi-negrito
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6), // Espaço vertical entre título e informações
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18), // Ícone de estrela
                        const SizedBox(width: 4),
                        // Nota do filme formatada com 1 casa decimal
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: GoogleFonts.poppins(color: Colors.white70),
                        ),
                        const SizedBox(width: 12),
                        // Exibe apenas o ano de lançamento (parte antes do primeiro "-")
                        Text(
                          movie.releaseDate.isNotEmpty
                              ? movie.releaseDate.split('-')[0] // Pega só "YYYY" do "YYYY-MM-DD"
                              : '----',                         // Placeholder se não houver data
                          style: GoogleFonts.poppins(color: Colors.white54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
