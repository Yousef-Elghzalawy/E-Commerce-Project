import 'package:finalproject/view/components/cart_badge.dart';
import 'package:finalproject/view/screens/cart_screen/cart_screen.dart';
import 'package:finalproject/view/screens/profile_screen/profile_screen.dart';
import 'package:finalproject/view/screens/product_screen/product_screen.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  static const List<Widget> screens = [
    ProductsScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: AppVariables.selectedNavIndex,
      builder: (context, index, _) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          body: IndexedStack(index: index, children: screens),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.whiteColor,
            selectedItemColor: AppColors.redColor,
            unselectedItemColor: AppColors.greyColor,
            selectedLabelStyle: AppTextstyle.navSelectedStyle,
            unselectedLabelStyle: AppTextstyle.navUnselectedStyle,
            currentIndex: index,
            onTap: AppFunctions.selectNav,
            items: const [
              BottomNavigationBarItem(
                  icon: AppIcons.homeIcon, label: AppAssets.homeLabel),
              BottomNavigationBarItem(
                  icon: CartBadge(icon: AppIcons.cartIcon),
                  label: AppAssets.cartLabel),
              BottomNavigationBarItem(
                  icon: AppIcons.profileIcon, label: AppAssets.profileLabel),
            ],
          ),
        );
      },
    );
  }
}
