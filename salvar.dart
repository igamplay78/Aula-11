import 'package:flutter/material.dart';
import 'pet_controle.dart';

class Salvar extends StatefulWidget {
  const Salvar({super.key});

  @override
  State<Salvar> createState() => _SalvarState();
}

class _SalvarState extends State<Salvar> {
  final controlaNome = TextEditingController();
  final controlaIdade = TextEditingController();
  String mensagem = '';

  @override
  void dispose() {
    controlaNome.dispose();
    controlaIdade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
            final idade = int.tryParse(controlaIdade.text);
            if (controlaNome.text.isEmpty || idade == null) {
              setState(() => mensagem = 'Digite o nome e a idade.');
              return;
            }
            await salvarPet(controlaNome.text, idade);
            controlaNome.clear();
            controlaIdade.clear();
            setState(() => mensagem = 'Pet salvo!');
          },
          child: const Text('Salvar'),
        ),
        Text(mensagem),
      ],
    );
  }
}
