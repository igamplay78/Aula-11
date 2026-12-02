import 'package:flutter/material.dart';
import 'pet.dart';
import 'pet_controle.dart';

class Atualizar extends StatefulWidget {
  const Atualizar({super.key});

  @override
  State<Atualizar> createState() => _AtualizarState();
}

class _AtualizarState extends State<Atualizar> {
  final controlaId = TextEditingController();
  final controlaNome = TextEditingController();
  final controlaIdade = TextEditingController();
  String mensagem = '';

  @override
  void dispose() {
    controlaId.dispose();
    controlaNome.dispose();
    controlaIdade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controlaId,
          decoration: const InputDecoration(hintText: 'Id do pet'),
        ),
        TextField(
          controller: controlaNome,
          decoration: const InputDecoration(hintText: 'Nome do pet'),
        ),
        TextField(
          controller: controlaIdade,
          decoration: const InputDecoration(hintText: 'Idade do pet'),
        ),
        ElevatedButton(
          onPressed: () async {
            final id = int.tryParse(controlaId.text);
            final idade = int.tryParse(controlaIdade.text);
            if (id == null || controlaNome.text.isEmpty || idade == null) {
              setState(() => mensagem = 'Digite o id, o nome e a idade.');
              return;
            }
            final alterados = await atualizarPet(
              Pet(id: id, nome: controlaNome.text, idade: idade),
            );
            setState(() {
              mensagem = alterados == 0 ? 'Pet não encontrado.' : 'Pet atualizado!';
            });
          },
          child: const Text('Atualizar'),
        ),
        Text(mensagem),
      ],
    );
  }
}
