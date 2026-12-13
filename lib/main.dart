import 'package:finalproject/view/screens/auth/login_screen.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

void main() => runApp(const ShoporaApp());

class ShoporaApp extends StatelessWidget {
  const ShoporaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Shopora',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: AppColors.redColor)),
        home: const LoginScreen(),
      );
}
