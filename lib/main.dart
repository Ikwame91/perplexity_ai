import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perplexity_query_quest/pages/homepage.dart';
import 'package:perplexity_query_quest/theme/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perplexity Query quest',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.submitButton),
        textTheme: GoogleFonts.interTextTheme(
          ThemeData.dark().textTheme.copyWith(
            bodyMedium: TextStyle(
              color: AppColors.whiteColor,
              fontSize: 16,
            )
          ),
          //a theme where everything is dark and when there is a dark theme
          //flutter provides a white by default
           
        ),
      ),
      home: const HomePage()
    );
  }
}

