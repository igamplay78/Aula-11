import 'package:flutter/material.dart';
import 'pet.dart';
import 'pet_controle.dart';

class Listar extends StatefulWidget {
  const Listar({super.key});

  @override
  State<Listar> createState() => _ListarState();
}

class _ListarState extends State<Listar> {
  late Future<List<Pet>> petsFuturo;

  @override
  void initState() {
    super.initState();
    petsFuturo = buscaPets();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Pet>>(
      future: petsFuturo,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          if (snapshot.data!.isEmpty) {
            return const Text('Nenhum pet salvo.');
          }
          return ListView(
            children: [
              for (var p in snapshot.data!)
                Text('${p.id} - ${p.nome} - ${p.idade} anos'),
            ],
          );
        } else if (snapshot.hasError) {
          return Text('${snapshot.error}');
        }
        return const Text('Carregando...');
      },
    );
  }
}
