import 'package:flutter/material.dart';

class OfferingService extends StatelessWidget {
  final String gambar;
  final String title;
  final double tinggi;
  final double lebar;

  const OfferingService({
    super.key,
    required this.gambar,
    required this.title,
    required this.tinggi,
    required this.lebar,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
          height: tinggi, // 200 untuk website
          width: lebar, // 200 untuk website
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Image(
                  image: AssetImage(gambar),
                  width: 80,
                  height: 80,
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  title,
                  overflow: TextOverflow.visible,
                  textAlign: TextAlign.center,
                )
              ],
            ),
          )),
    );
  }
}
