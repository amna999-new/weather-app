import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'package:wheather_app/screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:
          isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme, // ✅ This line
      home: SplashScreen(
        isDarkMode: isDarkMode,
        toggleTheme: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),

      debugShowCheckedModeBanner: false,
    );
  }
}
