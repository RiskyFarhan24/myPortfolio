import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMedia extends StatelessWidget {
  final String iconAssetPath;
  final String url;

  const SocialMedia({
    super.key,
    required this.iconAssetPath,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final urlLaunch = Uri.parse(url);
          if (await canLaunchUrl(urlLaunch)) {
            await launchUrl(urlLaunch);
          } else {
            throw 'Could not launch $url';
          }
        },
        child:  Image.asset(iconAssetPath, width: 40, height: 40,),
      ),
    );
  }
}
