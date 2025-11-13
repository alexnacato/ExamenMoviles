import 'package:flutter/material.dart';
import 'esquema_color.dart';

class TemaBotones {
  static final ButtonStyle principal = ElevatedButton.styleFrom(
    backgroundColor: ColorApp.primario,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    elevation: 3,
  );
}
