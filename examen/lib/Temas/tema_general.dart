import 'package:flutter/material.dart';
import 'esquema_color.dart';
import 'tipografia.dart';

class TemaGeneral {
  static final ThemeData tema = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: ColorApp.primario,
      secondary: ColorApp.secundario,
      background: ColorApp.fondo,
    ),
    textTheme: TipografiaApp.texto,
  );
}
