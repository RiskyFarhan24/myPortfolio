import 'package:flutter/material.dart';

class ReusableProject {
  final String judul;
  final String deskripsi;
  final String image;

  ReusableProject({
    required this.judul,
    required this.deskripsi,
    required this.image,
    
  });
  
}


class ReusableLandingPage extends StatelessWidget {
  final String title;
  final TextStyle style;
  const ReusableLandingPage({super.key, required this.title, required this.style});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 600) {
      // For mobile screens, use a smaller font size
      return Text(title, style: style.copyWith(fontSize: style.fontSize! * 0.9));
    } else if (screenWidth < 1200) {
      // For tablet screens, use a medium font size
      return Text(title, style: style.copyWith(fontSize: style.fontSize! * 1.0));
    }
    return Text(title, style: style);
  }
}
