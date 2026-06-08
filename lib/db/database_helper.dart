import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/movie.dart';

// Classe responsável pelo BANCO DE DADOS LOCAL (sqflite).
// Guarda os filmes favoritados pelo usuário no dispositivo.
class DatabaseHelper {
  // Singleton: garante uma única instância do banco em todo o app.
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database; // Referência ao banco (nula até ser inicializado)

  DatabaseHelper._init(); // Construtor privado — impede instâncias externas

  // Getter que retorna o banco existente ou inicializa um novo
  Future<Database> get database async {
    if (_database != null) return _database!; // Se já existe, retorna direto
    _database = await _initDB('filmflix.db'); // Caso contrário, inicializa
    return _database!;
  }

  // Inicializa o banco e cria a tabela de favoritos.
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath(); // Obtém o diretório padrão de bancos do SO
    final path = join(dbPath, fileName);     // Monta o caminho completo do arquivo .db

    return await openDatabase(
      path,
      version: 1, // Versão do schema — usada para migrações futuras
      onCreate: (db, version) async {
        // Cria a tabela "favorites" na primeira vez que o banco é aberto
        await db.execute('''
          CREATE TABLE favorites (
            id INTEGER PRIMARY KEY,
            title TEXT,
            overview TEXT,
            posterPath TEXT,
            voteAverage REAL,
            releaseDate TEXT
          )
        ''');
      },
    );
  }

  // Adiciona um filme aos favoritos.
  Future<void> addFavorite(Movie movie) async {
    final db = await instance.database; // Obtém a referência ao banco
    await db.insert(
      'favorites',              // Nome da tabela
      movie.toMap(),            // Converte o objeto Movie em Map para inserção
      conflictAlgorithm: ConflictAlgorithm.replace, // Se o id já existe, substitui
    );
  }

  // Remove um filme dos favoritos pelo id.
  Future<void> removeFavorite(int id) async {
    final db = await instance.database; // Obtém a referência ao banco
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]); // Deleta pelo id
  }

  // Verifica se um filme já está favoritado.
  Future<bool> isFavorite(int id) async {
    final db = await instance.database; // Obtém a referência ao banco
    final result = await db.query('favorites', where: 'id = ?', whereArgs: [id]); // Consulta pelo id
    return result.isNotEmpty; // Retorna true se encontrou algum registro
  }

  // Retorna todos os filmes favoritos salvos.
  Future<List<Movie>> getFavorites() async {
    final db = await instance.database; // Obtém a referência ao banco
    final result = await db.query('favorites'); // Busca todos os registros da tabela
    return result.map((map) => Movie.fromMap(map)).toList(); // Converte cada Map em Movie
  }
}
