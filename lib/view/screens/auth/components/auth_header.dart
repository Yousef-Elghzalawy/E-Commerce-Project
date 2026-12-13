import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.shopping_bag, size: 90, color: AppColors.primary),
        const SizedBox(height: 16),
        Text(title, style: AppTextstyle.authTitle),
        const SizedBox(height: 8),
        Text(subtitle, style: AppTextstyle.authSubtitle, textAlign: TextAlign.center),
      ],
    );
  }
}
