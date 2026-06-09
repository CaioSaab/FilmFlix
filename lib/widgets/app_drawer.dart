import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// COMPONENTE em arquivo separado: o Drawer (menu lateral) do Scaffold.
// Requisito atendido: "Drawer no Scaffold".
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF15121F), // Cor de fundo do drawer (roxo-escuro)
      child: ListView(
        padding: EdgeInsets.zero, // Remove o padding padrão do ListView
        children: [
          // Cabeçalho do drawer com gradiente roxo-rosa
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7B2FF7), Color(0xFFF107A3)], // Gradiente de roxo para rosa
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,  // Centraliza verticalmente
              crossAxisAlignment: CrossAxisAlignment.start, // Alinha à esquerda
              children: [
                const Icon(Icons.movie_filter, color: Colors.white, size: 42), // Ícone do app
                const SizedBox(height: 8), // Espaço entre ícone e texto
                Text(
                  'FilmFlix',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold, // Título em negrito
                  ),
                ),
                // Subtítulo do app no drawer
                Text(
                  'Seu catálogo de filmes',
                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          // Item "Sobre o app" — abre um AlertDialog com informações
          _item(context, Icons.info_outline, 'Sobre o app', () {
            Navigator.pop(context); // Fecha o drawer antes de abrir o dialog
            showDialog(
              context: context,
              builder: (dialogContext) => AlertDialog(
                backgroundColor: const Color(0xFF1F1B2E), // Fundo escuro do dialog
                title: Text('Sobre',
                    style: GoogleFonts.poppins(color: Colors.white)),
                content: Text(
                  'FilmFlix é um catálogo de filmes feito em Flutter, '
                  'usando a API do TMDB e banco de dados local para favoritos.',
                  style: GoogleFonts.poppins(color: Colors.white70),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext), // Fecha o dialog
                    child: const Text('Fechar'),
                  ),
                ],
              ),
            );
          }),
          // Item "Equipe" — abre um AlertDialog com os nomes dos integrantes
          _item(context, Icons.group, 'Equipe', () {
            Navigator.pop(context); // Fecha o drawer antes de abrir o dialog
            showDialog(
              context: context,
              builder: (dialogContext) => AlertDialog(
                backgroundColor: const Color(0xFF1F1B2E), // Fundo escuro do dialog
                title: Text('Equipe',
                    style: GoogleFonts.poppins(color: Colors.white)),
                // Lista de integrantes separados
                content: Text(
                  'Felipe Braz\nCaio Saab\nEduardo Roberto\nRichard Reiel',
                  style: GoogleFonts.poppins(color: Colors.white70),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext), // Fecha o dialog
                    child: const Text('Fechar'),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // Função auxiliar para criar cada item do menu.
  // Recebe: contexto, ícone, título e ação ao tocar
  Widget _item(
      BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.purpleAccent), // Ícone à esquerda em roxo
      title: Text(title, style: GoogleFonts.poppins(color: Colors.white)), // Título branco
      onTap: onTap, // Executa a ação passada ao tocar no item
    );
  }
}
