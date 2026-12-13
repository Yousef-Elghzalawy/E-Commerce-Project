import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_button_style.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(AppAssets.quantityLabel,
            style: AppTextstyle.quantityLabelStyle),
        Row(
          children: [
            ElevatedButton(
              onPressed: onDecrease,
              style: AppButtonstyle.quantityButtonStyle,
              child: AppIcons.quantityMinusIcon,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Text('$quantity', style: AppTextstyle.quantityValueStyle),
            ),
            ElevatedButton(
              onPressed: onIncrease,
              style: AppButtonstyle.quantityButtonStyle,
              child: AppIcons.quantityPlusIcon,
            ),
          ],
        ),
      ],
    );
  }
}
