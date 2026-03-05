import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.green),
      ),
      home: const MyHomePage(title: 'Frases do dia'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String fraseAtual = 'Clique abaixo para gerar uma frase!';

  List<String> listaFrases = [
    'Hello, Good Morning',
    'Hi, how are you',
    'Sejá bem vindo ao flutter',
    'Vamos querer?',
    'Marcha nas bonecas'
  ];

  void gerarFrase(){
    int numero = Random().nextInt(listaFrases.length);
    setState(() {
      fraseAtual = listaFrases[numero];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Image.asset('assets/logo.png'),
            const SizedBox(height: 20),
            Text(
              fraseAtual,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20)
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
                onPressed: gerarFrase,
                child: const Text("Nova Frase")),
          ],
        ),
      ),
    );
  }
}
