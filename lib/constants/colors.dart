import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color.fromARGB(255, 10, 105, 77);
  static const Color secondary = Color.fromARGB(255, 203, 131, 15);
  static const Color background = Color.fromARGB(255, 207, 198, 198);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF757575);

  static List<BoxShadow> customShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 20,
      spreadRadius: 1,
      offset: Offset(0, 10),
    ),
  ];
}
