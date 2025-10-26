import 'package:flutter/material.dart';

class AppTextStyle {
  static const TextStyle introducingStyle = TextStyle(
    fontSize: 30,
    color: Colors.white,
    fontWeight: FontWeight.bold);

  static const TextStyle nameStyle = TextStyle(
      fontFamily: 'assets/Italiana-Regular.ttf',
      fontSize: 67,
      fontWeight: FontWeight.bold,
      color: Colors.white);

  static const TextStyle titleStyle = TextStyle(
      fontFamily: 'assets/Italiana-Regular.ttf',
      // fontStyle: FontStyle.italic,
      fontSize: 15,
      fontWeight: FontWeight.bold,
      color: const Color.fromARGB(255, 192, 189, 189));

  static const TextStyle deskripStyle = TextStyle(
      
      fontStyle: FontStyle.italic,
      fontSize: 15,
      fontWeight: FontWeight.bold,
      color: const Color.fromARGB(255, 192, 189, 189));
}
