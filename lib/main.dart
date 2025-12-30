import 'package:flutter/material.dart';
import './constants/app_colors.dart';
import './login.dart';

void main() {
  runApp(const Igram());
}

class Igram extends StatelessWidget {
  const Igram({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
      ),
      home: const Login(), // Start with login
    );
  }
}