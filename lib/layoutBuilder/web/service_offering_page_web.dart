import 'package:flutter/material.dart';
import 'package:portofolio_testing/reusable/offering_service.dart';

class ServiceOfferingPageWeb extends StatelessWidget {
  const ServiceOfferingPageWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 50,
        children: [
          OfferingService(
              gambar: 'assets/frontend.png',
              title:
                  'UI/UX Design',  
              tinggi: 200,
              lebar: 200),
          OfferingService(
              gambar: 'assets/development.png',
              title:
                  'Mobile App Development',
              tinggi: 200,
              lebar: 200),
          OfferingService(
              gambar: 'assets/chip.png',
              title:
                  'Artificial Intelligence',
              tinggi: 200,
              lebar: 200),
        ]);
  }
}
