import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'pet.dart';

Database? banco;

Future<Database> abreBanco() async {
  banco ??= await openDatabase(
    join(await getDatabasesPath(), 'pets.db'),
    version: 1,
    onCreate: (db, version) {
      return db.execute(
        'CREATE TABLE pets (id INTEGER PRIMARY KEY AUTOINCREMENT, nome TEXT, idade INTEGER)',
      );
    },
  );
  return banco!;
}

Future<void> salvarPet(String nome, int idade) async {
  final db = await abreBanco();
  await db.insert('pets', {'nome': nome, 'idade': idade});
}

Future<List<Pet>> buscaPets() async {
  final db = await abreBanco();
  final linhas = await db.query('pets');
  return linhas.map((e) => Pet.fromMap(e)).toList();
}

Future<int> atualizarPet(Pet pet) async {
  final db = await abreBanco();
  return db.update('pets', pet.toMap(), where: 'id = ?', whereArgs: [pet.id]);
}

Future<int> apagarPet(int id) async {
  final db = await abreBanco();
  return db.delete('pets', where: 'id = ?', whereArgs: [id]);
}
