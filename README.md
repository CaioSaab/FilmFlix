# 🎬 FilmFlix — Catálogo de Filmes (Flutter)

Trabalho Final de Sistemas Móveis P2. App de catálogo de filmes que consome a
API do **TMDB**, salva favoritos em **banco de dados local** e tem 4 telas.

**Equipe:** Felipe Braz · Caio Saab · Eduardo Roberto · Richard Reiel

---

## ▶️ Como rodar

1. Tenha o Flutter instalado (`flutter --version`).
2. Crie um projeto vazio e substitua a pasta `lib` e o `pubspec.yaml`, OU
   abra esta pasta direto.
3. No terminal, dentro da pasta do projeto:

```bash
flutter pub get
flutter run
```

> Precisa de internet (a busca de filmes usa a API do TMDB).
> A chave de API usada é pública de demonstração e já está no código.

---

## ✅ Onde cada requisito foi atendido

| Requisito | Onde está |
|---|---|
| Navegação entre telas (≥3) com passagem de parâmetro | `main.dart` (BottomNav) + `Navigator.push` passando o objeto `Movie` para `DetailScreen` |
| Banco de dados local | `db/database_helper.dart` (sqflite) — favoritos |
| API REST | `services/movie_service.dart` (TMDB via `http`) |
| Componentes Stateful | `home_screen`, `search_screen`, `favorites_screen`, `detail_screen`, `MainNavigation` |
| BottomNavigationBar | `main.dart` |
| Drawer no Scaffold | `widgets/app_drawer.dart` usado na `home_screen` |
| Animação | `Hero` (card → detalhe) + `AnimatedContainer` (botão favoritar) em `detail_screen` |
| Biblioteca do pub.dev (fora de DB/API) | `google_fonts` e `carousel_slider` |
| Componentes em arquivos separados com parâmetros | `widgets/movie_card.dart` (recebe `movie` e `onTap`), `widgets/app_drawer.dart` |

> Implementamos **3** dos componentes especiais (Drawer, BottomNavigationBar e
> animação) sendo que era exigido **apenas 1** — sobra conteúdo para a arguição.

---

## 🎤 Divisão da apresentação (1 tela por integrante)

### 👤 Felipe Braz — Tela Início (`home_screen.dart`)
- Explica o **CarouselSlider** (biblioteca `carousel_slider` do pub.dev).
- Mostra o **Drawer** (menu lateral, arquivo `app_drawer.dart`).
- Explica o `FutureBuilder` carregando os filmes populares da **API REST**.
- Mostra que usa o componente reutilizável `MovieCard`.

### 👤 Caio Saab — Tela Buscar (`search_screen.dart`)
- Explica o **componente Stateful**: a lista muda conforme o usuário digita.
- Mostra a chamada à **API REST** (`searchMovies`) no `MovieService`.
- Explica o `TextEditingController` e os estados de loading / vazio / resultado.

### 👤 Eduardo Roberto — Tela Favoritos (`favorites_screen.dart`)
- Explica o **banco de dados local** (sqflite) lendo os favoritos salvos.
- Mostra o `DatabaseHelper.getFavorites()` e o ciclo de recarregar a lista.
- Explica o `initState` e o estado de lista vazia.

### 👤 Richard Reiel — Tela Detalhes (`detail_screen.dart`)
- Explica a **passagem de parâmetro**: a tela recebe o objeto `Movie`.
- Mostra as **animações**: `Hero` (imagem) e `AnimatedContainer` (botão).
- Explica a **gravação no banco** ao favoritar/desfavoritar.

> Dica: o `main.dart` (BottomNavigationBar) e os arquivos de `models/`,
> `services/` e `widgets/` são compartilhados — qualquer um pode citá-los,
> mas combinem antes quem fala de cada base.

---

## 🗂 Estrutura dos arquivos

```
lib/
├── main.dart                 # App + BottomNavigationBar
├── models/
│   └── movie.dart            # Modelo Movie (fromJson / toMap)
├── services/
│   └── movie_service.dart    # API REST (TMDB)
├── db/
│   └── database_helper.dart  # Banco local (sqflite)
├── widgets/
│   ├── movie_card.dart       # Componente reutilizável (com parâmetros)
│   └── app_drawer.dart       # Drawer
└── screens/
    ├── home_screen.dart      # Felipe
    ├── search_screen.dart    # Caio
    ├── favorites_screen.dart # Eduardo
    └── detail_screen.dart    # Richard
```
