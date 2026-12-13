import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class AuthFooter extends StatelessWidget {
  final String text;
  final String linkText;
  final VoidCallback onTap;

  const AuthFooter({
    super.key,
    required this.text,
    required this.linkText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text, style: AppTextstyle.authSubtitle),
        GestureDetector(
          onTap: onTap,
          child: Text(linkText, style: AppTextstyle.authLink),
        ),
      ],
    );
  }
}
