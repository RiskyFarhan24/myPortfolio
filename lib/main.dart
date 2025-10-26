import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portofolio_testing/screen/home_screen.dart';
import 'package:portofolio_testing/utils/constant.dart';
import 'package:responsive_framework/responsive_framework.dart';

void main() {
  runApp(PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio Saya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: AppColors.card,
        textTheme: GoogleFonts.notoSansGeorgianTextTheme(Theme.of(context).textTheme)
        //plusJakartaSansTextTheme(Theme.of(context).textTheme)
        //notoSansGeorgianTextTheme(Theme.of(context).textTheme)
      ),
      home: PortfolioHomePage(),
      builder: (context, child) => ResponsiveBreakpoints.builder(
         breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
        child: PortfolioHomePage()
      ),
    );
  }
}
