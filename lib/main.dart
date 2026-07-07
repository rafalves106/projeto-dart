import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

// 1. O Widget principal (Estático)
class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Remove a faixa de debug do canto
      home: TelaPrincipal(), // Define qual será a primeira tela do app
    );
  }
}

// 2. A nossa Tela (Dinâmica)
class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  // Variável que guarda o estado (o texto que vai mudar)
  String mensagem = "Olá, Mundo!";
  String textoAjuda = "Escolha o primeiro valor";
  int contador = 0;
  String calculo = "";
  int? valor1;
  int? valor2;

  void tipProgress() {
    setState(() {
      if (valor1 == null && valor2 == null) {
        textoAjuda = "Escolha o primeiro valor";
      }

      if (valor1 != null && valor2 == null) {
        textoAjuda = "Escolha o segundo valor";
      }

      if (valor1 != null && valor2 != null) {
        textoAjuda = "Escolha a operação";
      }
    });
  }

  void definirCalculo(String valor) {
    setState(() {
      calculo = valor;
    });
  }

  void definirValor(int valor) {
    setState(() {
      if (valor1 == null) {
        valor1 = valor;
        tipProgress();
      } else {
        valor2 = valor;
        tipProgress();
      }
    });
  }

  void zerarValores() {
    setState(() {
      valor1 = null;
      valor2 = null;
    });
  }

  void zerarContador() {
    setState(() {
      contador = 0;
    });
  }

  void calcular() {
    if (calculo == "Soma") {
      setState(() {
        contador = (valor1 ?? 0) + (valor2 ?? 0);
      });
      zerarValores();
    } else if (calculo == "Subtração") {
      setState(() {
        contador = (valor1 ?? 0) - (valor2 ?? 0);
      });
      zerarValores();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Primeiro App'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              textoAjuda, // Exibe o texto de ajuda
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              contador.toString(), // Exibe o valor do contador
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20), // Um espaço de 20 pixels de altura
            ElevatedButton(
              onPressed: () =>
                  definirValor(1), // Quando clica, roda a função definirValor1
              child: const Text('1'),
            ),
            const SizedBox(height: 20), // Um espaço de 20 pixels de altura
            ElevatedButton(
              onPressed: () =>
                  definirValor(2), // Quando clica, roda a função definirValor1
              child: const Text('2'),
            ),
            ElevatedButton(
              onPressed: () => definirCalculo(
                "Subtração",
              ), // Quando clica, roda a função definirCalculo
              child: const Text('-'),
            ),
            const SizedBox(height: 20), // Um espaço de 20 pixels de altura
            ElevatedButton(
              onPressed: () => definirCalculo(
                "Soma",
              ), // Quando clica, roda a função definirCalculo
              child: const Text('+'),
            ),
            const SizedBox(height: 20), // Um espaço de 20 pixels de altura
            ElevatedButton(onPressed: () => calcular(), child: const Text('=')),
            const SizedBox(height: 20), // Um espaço de 20 pixels de altura
            ElevatedButton(
              onPressed: () => zerarContador(),
              child: const Text('C'),
            ),
          ],
        ),
      ),
    );
  }
}
