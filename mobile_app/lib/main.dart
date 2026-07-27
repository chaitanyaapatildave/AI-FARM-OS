import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';

void main() {
  runApp(const AIFarmOS());
}

class AIFarmOS extends StatelessWidget {
  const AIFarmOS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Farm OS',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}