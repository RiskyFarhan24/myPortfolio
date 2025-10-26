import 'package:flutter/material.dart';
import 'package:portofolio_testing/reusable/offering_service.dart';

class ServiceOfferingPage extends StatelessWidget {
  const ServiceOfferingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            OfferingService(
                gambar: 'assets/frontend.png',
                title:
                    'UI/UX Design',
                tinggi: 220,
                lebar: 160),
            OfferingService(
                gambar:'assets/development.png',
                title:
                    'Mobile App Development',
                tinggi: 220,
                lebar: 160),
            OfferingService(
                gambar: 'assets/chip.png',
                title:
                    'Artificial Intelligence',
                tinggi: 220,
                lebar: 160),
          ]),
    );
  }
}
