import 'package:flutter/material.dart';
import 'Temas/tema_general.dart';
import 'Widget/Organismo/pantalla_principal.dart';

void main() {
  runApp(const BancoApp());
}

class BancoApp extends StatelessWidget {
  const BancoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banco Bandido de Peluche',
      theme: TemaGeneral.tema,
      home: const PantallaPrincipal(),
      debugShowCheckedModeBanner: false,
    );
  }
}
