import 'package:flutter/material.dart';
import 'pet_controle.dart';

class Apagar extends StatefulWidget {
  const Apagar({super.key});

  @override
  State<Apagar> createState() => _ApagarState();
}

class _ApagarState extends State<Apagar> {
  final controlaId = TextEditingController();
  String mensagem = '';

  @override
  void dispose() {
    controlaId.dispose();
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
        ElevatedButton(
          onPressed: () async {
            final id = int.tryParse(controlaId.text);
            if (id == null) {
              setState(() => mensagem = 'Digite o id.');
              return;
            }
            final apagados = await apagarPet(id);
            setState(() {
              mensagem = apagados == 0 ? 'Pet não encontrado.' : 'Pet apagado!';
            });
          },
          child: const Text('Apagar'),
        ),
        Text(mensagem),
      ],
    );
  }
}
