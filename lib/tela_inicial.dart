import 'package:flutter/material.dart';
import 'segunda_tela.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key});

  // Método criado para abrir a próxima tela
  // Recebe o contexto da aplicação
  void abrirSegundaTela(BuildContext context) {
    // Navigator é responsável pela navegação
    // push() abre uma nova tela
    Navigator.push(
      context,

      // Cria o caminho para outra tela
      MaterialPageRoute(
        // Informa qual tela será aberta
        builder: (context) => const SegundaTela(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tela Inicial"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            abrirSegundaTela(context);
          },
          child: const Text("Abrir Segunda Tela"),
        ),
      ),
    );
  }
}