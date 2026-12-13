import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppButtonstyle {
  static final ButtonStyle quantityButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.lavenderColor,
    elevation: 0,
    padding: EdgeInsets.zero,
    fixedSize: const Size(44, 44),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );
  static final ButtonStyle addToCartButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.redColor,
    shape: const StadiumBorder(),
  );
}
