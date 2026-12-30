import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'theme/app_colors.dart';

export 'screens/home_page.dart' show MyHomePage;

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNIQLO THAILAND',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kUniqloRed,
          primary: kUniqloRed,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: kTextPrimary,
          elevation: 0,
        ),
      ),
      home: const MyHomePage(title: 'UNIQLO'),
    );
  }
}
