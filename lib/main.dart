import 'package:flutter/material.dart';
import 'screens/verification_success_screen.dart';
import 'constants/app_colors.dart';

void main() {
  runApp(const TrystApp());
}

class TrystApp extends StatelessWidget {
  const TrystApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        fontFamily: 'Roboto',
      ),
      home: const VerificationSuccessScreen(),
    );
  }
}