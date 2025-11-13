import 'package:flutter/material.dart';
import 'esquema_color.dart';

class FondoApp {
  // 🌅 Fondo principal con degradado moderno
  static const BoxDecoration degradadoPrincipal = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        ColorApp.primario,
        ColorApp.secundario,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );

  // 💼 Fondo neutro para formularios o secciones secundarias
  static const BoxDecoration fondoFormulario = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFFF7F9FB),
        Color(0xFFE3E9F0),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  );

  // 🌙 Fondo oscuro elegante (modo alternativo)
  static const BoxDecoration fondoOscuro = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xFF141E30),
        Color(0xFF243B55),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );

  // 🌈 Fondo con leve textura de transparencia
  static const BoxDecoration fondoTransparente = BoxDecoration(
    color: Colors.white70,
    borderRadius: BorderRadius.all(Radius.circular(16)),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 12,
        offset: Offset(0, 6),
      )
    ],
  );
}
