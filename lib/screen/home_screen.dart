// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:portofolio_testing/layoutBuilder/mobile/about_me_mobile.dart';
import 'package:portofolio_testing/layoutBuilder/mobile/mobile_page.dart';
import 'package:portofolio_testing/layoutBuilder/mobile/service_offering_page.dart';
import 'package:portofolio_testing/layoutBuilder/web/about_me_web.dart';
import 'package:portofolio_testing/layoutBuilder/web/service_offering_page_web.dart';
import 'package:portofolio_testing/layoutBuilder/web/website_page.dart';
import 'package:portofolio_testing/reusable/product_container.dart';
import 'package:portofolio_testing/utils/constant.dart';

class PortfolioHomePage extends StatelessWidget {
  const PortfolioHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.workspace_premium),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Services',
              style:
                  TextStyle(color: AppColors.accentYellowBright, fontSize: 15),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text('About Me',
                style: TextStyle(
                    color: AppColors.accentYellowBright, fontSize: 15)),
          )
        ],
        // Tambahkan logo dan tombol jika perlu
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 800;
          return SingleChildScrollView(
            child: Column(
              children: [
                isMobile ? IntroduceMobilePage() : IntroduceWebPage(),
                SizedBox(height: 50),
                Center(
                  child: isMobile ? AboutMeMobile() : AboutMeWeb(),
                ),
                isMobile ? ServiceOfferingPage() : ServiceOfferingPageWeb(),
                SizedBox(
                  height: 50,
                ),
                Container(
                  width: double.infinity,
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Center(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Recently Project',
                            style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color:
                                    const Color.fromARGB(255, 192, 189, 189))),
                        SizedBox(
                          height: 20,
                        ),
                        SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                                spacing: 50.0,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ProductContainer(image: 'assets/BananaS2pic.jpg',),
                                  ProductContainer(image: 'assets/BobaGo1.jpg',),
                                  ProductContainer(image: 'assets/Bananas Recently project.png',),
                                ]))
                                // tambahkan body disini
                      ]),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
