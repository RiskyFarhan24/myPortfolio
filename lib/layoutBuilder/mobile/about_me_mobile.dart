// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';

class AboutMeMobile extends StatelessWidget {
  const AboutMeMobile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text('About Me',
          style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 192, 189, 189))),
      Center(
        // Bungkus dengan Center agar container itu sendiri berada di tengah layar
        child: Container(
          width: 400, // <-- Gunakan lebar yang lebih masuk akal
          padding: const EdgeInsets.all(
              16.0), // Beri sedikit jarak antara teks dan tepi container
          child: Text(
            "Welcome to my portfolio. I am a Mobile App Developer who is passionate about building functional and efficient apps with a great user experience (UI/UX). With expertise in Flutter, focus on clean code and resilient architecture. Let's turn your idea into reality.",
            textAlign: TextAlign
                .center, // Tetap gunakan ini untuk meratakan teks
            style: TextStyle(
              fontSize: 15,
              color: Colors.white,
              height:
                  1.5, // Beri jarak antar baris agar lebih mudah dibaca
            ),
          ),
        ),
      ),
      SizedBox(
        height: 10,
      ),
      Text('Services I Offer',
          style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 192, 189, 189))),
      SizedBox(
        height: 30,
      ),
      
    ]);
  }
}
