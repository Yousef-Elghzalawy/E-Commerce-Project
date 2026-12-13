import 'package:finalproject/model/cart_item_model.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class CartBadge extends StatelessWidget {
  final Widget icon;

  const CartBadge({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<CartItemModel>>(
      valueListenable: AppVariables.cartItems,
      builder: (context, _, _) {
        final count = AppFunctions.cartCount();
        return Badge(
          isLabelVisible: count > 0,
          label: Text('$count'),
          backgroundColor: AppColors.redColor,
          child: icon,
        );
      },
    );
  }
}
