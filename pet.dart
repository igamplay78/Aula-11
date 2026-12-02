class Pet {
  final int id;
  final String nome;
  final int idade;

  const Pet({required this.id, required this.nome, required this.idade});

  Map<String, Object?> toMap() {
    return {'id': id, 'nome': nome, 'idade': idade};
  }

  factory Pet.fromMap(Map<String, Object?> mapa) {
    return Pet(
      id: mapa['id'] as int,
      nome: mapa['nome'] as String,
      idade: mapa['idade'] as int,
    );
  }
}
