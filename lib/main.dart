import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';

// Ponto de entrada do app: o Flutter chama main() ao iniciar
void main() {
  runApp(const FilmFlixApp()); // Inicia o app com o widget raiz
}

// Widget raiz sem estado — configura o tema e a rota inicial
class FilmFlixApp extends StatelessWidget {
  const FilmFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FilmFlix',                        // Nome do app (usado pelo SO)
      debugShowCheckedModeBanner: false,         // Remove o banner "DEBUG" do canto
      theme: ThemeData(
        useMaterial3: true,                      // Ativa o Material Design 3
        scaffoldBackgroundColor: const Color(0xFF15121F), // Cor de fundo padrão das telas
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7B2FF7),    // Cor semente para gerar o esquema de cores (roxo)
          brightness: Brightness.dark,           // Tema escuro
        ),
      ),
      home: const MainNavigation(), // Define a tela inicial como a navegação principal
    );
  }
}

// Tela "casca" que controla o BottomNavigationBar (requisito atendido).
// Alterna entre as 3 telas principais: Início, Buscar e Favoritos.
// É COM ESTADO (Stateful) porque guarda qual aba está selecionada.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

// Estado que controla o índice da aba atual
class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0; // Índice da aba selecionada (0 = Início)

  // As telas correspondentes a cada aba.
  final List<Widget> _screens = const [
    HomeScreen(),     // Aba 0 — tela inicial com carrossel e lista
    SearchScreen(),   // Aba 1 — tela de busca por nome
    FavoritesScreen(), // Aba 2 — tela de filmes favoritados
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack mantém todas as telas vivas na memória, apenas mostrando a ativa
      body: IndexedStack(
        index: _currentIndex, // Exibe apenas a tela do índice atual
        children: _screens,
      ),
      // Barra de navegação inferior com 3 abas
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,                          // Aba atualmente selecionada
        onTap: (index) => setState(() => _currentIndex = index), // Muda de aba ao tocar
        backgroundColor: const Color(0xFF1F1B2E),            // Cor de fundo da barra
        selectedItemColor: Colors.purpleAccent,              // Cor do ícone/label selecionado
        unselectedItemColor: Colors.white54,                 // Cor dos ícones/labels não selecionados
        selectedLabelStyle: GoogleFonts.poppins(),           // Fonte do label selecionado
        unselectedLabelStyle: GoogleFonts.poppins(),         // Fonte dos labels não selecionados
        type: BottomNavigationBarType.fixed,                 // Impede que os itens se movam ao selecionar
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),      // Aba 0
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),    // Aba 1
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'), // Aba 2
        ],
      ),
    );
  }
}
