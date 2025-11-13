import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaFormulario {
  static InputDecoration decoracionCampo(String etiqueta) {
    return InputDecoration(
      labelText: etiqueta,
      labelStyle: const TextStyle(color: ColorApp.secundario),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: ColorApp.primario, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
