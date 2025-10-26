import 'package:flutter/material.dart';
import 'package:portofolio_testing/model/myProject_koleksi.dart';
import 'package:portofolio_testing/reusable/social_media.dart';
import 'package:portofolio_testing/style/text_style/text_style_static.dart';
import 'package:portofolio_testing/utils/constant.dart';

class IntroduceMobilePage extends StatelessWidget {
  const IntroduceMobilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisikan tinggi container ikon agar mudah dihitung posisinya
    const double socialIconsContainerHeight = 70.0;

    return Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            "Hi, I'm\nRisky Farhan,\nMobile App Developer",
            textAlign: TextAlign.start,
            style: TextStyle(
                // letterSpacing: 1.5,
                fontSize: 45,
                color: Colors.white,
                fontWeight: FontWeight.w900,
                shadows: [
                  const Shadow(offset: Offset(-1.5, 4), color: Colors.black),
                  const Shadow(offset: Offset(3, 4), color: Colors.black),
                  const Shadow(offset: Offset(3, 4), color: Colors.black),
                  const Shadow(offset: Offset(3, 4), color: Colors.black),
                ]),
          ),
          SizedBox(height: 10),
          // ReusableLandingPage(
          //   title: 'Mobile App Developer and UI/UX Designer',
          //   style: AppTextStyle.introducingStyle.copyWith(color: Colors.white)
          // ),
          SizedBox(height: 10),
          ReusableLandingPage(
            title:
                "Create powerful, innovative, and efficient mobile applications to turn your business ideas into functional and engaging solutions.",
            style: AppTextStyle.deskripStyle.copyWith(fontSize: 18, fontStyle: FontStyle.normal ),
          ),

          // Gunakan Stack sebagai widget terluar untuk menumpuk elemen.
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40),
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(50),
                    child: Container(
                        color: Colors.grey,
                        child: Image.asset('assets/erasebgedited2.png',height: 350,)),
                  ),
                  SizedBox(height: 20),
                  // PENTING: Beri ruang di bagian bawah Column
                  // setinggi setengah dari container ikon agar ikon tidak menimpa teks.
                  SizedBox(height: socialIconsContainerHeight / 2 + 20),
                ],
              ),
            ),
          ),
          
          // Elemen 2: Ikon sosial media yang diposisikan di bawah
          // Ini sekarang adalah anak langsung dari Stack, jadi ini valid.
          Center(
            child: Container(
              width: 250,
              height: socialIconsContainerHeight,
              decoration: BoxDecoration(
                color: AppColors.card, // Warna latar belakang ikon
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 10,
                  ),
                ],
              ),
              padding: EdgeInsets.symmetric(
                  horizontal: 20.0), // Padding di dalam container ikon
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SocialMedia(
                      iconAssetPath: 'assets/gmailIcons.png',
                      url:
                          'mailto:riskyfarhan403@gmail.com?subject=&body=Halo,%20How%20are%20you?'),
                  SizedBox(width: 25),
                  SocialMedia(
                      iconAssetPath: 'assets/linkinIcons.png',
                      url:
                          'https://www.linkedin.com/in/risky-farhan-387142292/'),
                  SizedBox(width: 25),
                  SocialMedia(
                      iconAssetPath: 'assets/github_logo.png',
                      url: 'https://github.com/RiskyFarhan24'),
                ],
              ),
            ),
          )
        ]));
  }
}
