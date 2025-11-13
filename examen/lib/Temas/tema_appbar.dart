import 'package:flutter/material.dart';
import 'tipografia.dart';
import 'esquema_color.dart';

class TemaAppBar {
  static AppBar crear(String titulo) {
    return AppBar(
      title: Text(
        titulo,
        style: TipografiaApp.texto.titleLarge?.copyWith(
          color: ColorApp.textoClaro,
        ),
      ),
      centerTitle: true,
      backgroundColor: ColorApp.primario,
      elevation: 4,
    );
  }
}
