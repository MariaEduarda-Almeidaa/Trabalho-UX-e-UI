import 'package:flutter/material.dart';
import 'telas/tela_inicial.dart';
import 'utils/cores.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: roxo),
        useMaterial3: true,
      ),
      home: const TelaInicial(),
    );
  }
}