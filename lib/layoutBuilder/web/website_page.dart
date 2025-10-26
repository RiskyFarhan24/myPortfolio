import 'package:flutter/material.dart';
import 'package:portofolio_testing/model/myProject_koleksi.dart';
import 'package:portofolio_testing/reusable/social_media.dart';
import 'package:portofolio_testing/style/text_style/text_style_static.dart';
import 'package:portofolio_testing/utils/constant.dart';

class IntroduceWebPage extends StatelessWidget {

  const IntroduceWebPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double socialIconsContainerHeight = 70.0;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 80.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hi, I'm",
                style: TextStyle(
                  letterSpacing: 5,
                  fontSize: 70,
                  color: Colors.white,
                  fontWeight: FontWeight.normal,
                  shadows: [
                            const Shadow(
                                offset: Offset(-1.5, 4),
                                color: Colors.black),
                            const Shadow(
                                offset: Offset(3, 4), color: Colors.black),
                            const Shadow(
                                offset: Offset(3, 4), color: Colors.black),
                            const Shadow(
                                offset: Offset(3, 4), color: Colors.black),
            ]),
              ),
              Text(
                "Risky Farhan",
                style: TextStyle(
                  letterSpacing: 5,
                  fontSize: 70,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                            const Shadow(
                                offset: Offset(-1.5, 4),
                                color: Colors.black),
                            const Shadow(
                                offset: Offset(3, 4), color: Colors.black),
                            const Shadow(
                                offset: Offset(3, 4), color: Colors.black),
                            const Shadow(
                                offset: Offset(3, 4), color: Colors.black),
            ]),
              ),
              Padding(
                padding: const EdgeInsets.only( left: 3),
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(color: AppColors.accentYellow),
                ),
              ),
              Row(
                children: [
                  ReusableLandingPage(
                    title: 'Mobile App Developer',
                    style: AppTextStyle.titleStyle.copyWith(fontSize: 20),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '|',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  ReusableLandingPage(
                      title: 'UI / UX Designer',
                      style: AppTextStyle.titleStyle.copyWith(fontSize: 20))
                ],
              ),
              SizedBox(height: 5),
              ReusableLandingPage(
                title: 'Create powerful, innovative, and efficient mobile applications\nto turn your business ideas into functional and engaging solutions.',
                style: AppTextStyle.deskripStyle,
              ),
              SizedBox(height: 20),
              //'
              Container(
                        height: socialIconsContainerHeight,
                        // Lebar bisa diatur agar tidak terlalu memanjang
                        // Atau biarkan saja agar mengikuti lebar child-nya (Row)
                        decoration: BoxDecoration(
                          color: AppColors.card, // Warna latar belakang ikon
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SocialMedia(
                                iconAssetPath: 'assets/gmailIcons.png',
                                url: 'mailto:riskyfarhan403@gmail.com?subject=&body=Halo,%20How%20are%20you?'),
                            SizedBox(width: 25),
                            SocialMedia(
                                iconAssetPath: 'assets/linkinIcons.png',
                                url: 'https://www.linkedin.com/in/risky-farhan-387142292/'),
                            SizedBox(width: 25),
                            SocialMedia(
                                iconAssetPath: 'assets/github_logo.png',
                                url: 'https://github.com/RiskyFarhan24'),
                          ],
                        ),
          )],
          ),
        ),
        SizedBox(
          width: 100,
        ),
        Center(
          child: SizedBox(
            height: 500,
            width: 800,
            child: Image.asset('assets/erasebgedited2.png')
          ),
        ),
      ],
    );
  }
}
