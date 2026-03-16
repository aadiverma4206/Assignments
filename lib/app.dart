import 'package:flutter/material.dart';
import 'package:flutter_project/RecipeApp/pages/front_page.dart';
import 'package:flutter_project/pages/home.dart';
import 'package:flutter_project/pages/journal.dart';
import 'package:flutter_project/pages/Login_registerPage/login.dart';
import 'package:flutter_project/pages/practice/practice.dart';
import 'package:flutter_project/utils/theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_project/RecipeApp/pages/hompage.dart';


//this handle the app theme and text size and style for App
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:" Aditya kumar",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    textTheme: GoogleFonts.latoTextTheme(
    ),
      ),
      // theme: AppTheme.lightTheme,
      // darkTheme: AppTheme.darkTheme,
      // themeMode: ThemeMode.system,
      home: Hompage12(),
      debugShowCheckedModeBanner: false,
    );
  }
}