import 'package:finalproject/model/profile/user_model.dart';
import 'package:finalproject/view/components/cart_badge.dart';
import 'package:finalproject/view/screens/profile_screen/profile_screen.dart';
import 'package:finalproject/view/screens/product_screen/components/category_chip.dart';
import 'package:finalproject/view/screens/product_screen/components/product_card.dart';
import 'package:finalproject/view/screens/product_screen/components/search_field.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});
  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  void refresh() => setState(() {});

  Widget buildGrid() {
    final products =
    AppFunctions.filterByCategory(AppFunctions.searchProducts());
    if (products.isEmpty) {
      return const Center(
        child: Text(AppAssets.noProductsText, style: AppTextstyle.emptyStyle),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, i) =>
          ProductCard(product: products[i]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          ValueListenableBuilder<UserModel?>(
            valueListenable: AppVariables.currentUser,
            builder: (context, user, _) {
              return UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: AppColors.backgroundColor),
                currentAccountPicture: const CircleAvatar(child: Icon(Icons.person, size: 34)),
                accountName: Text(user?.name ?? 'Guest User'),
                accountEmail: Text(user?.email ?? 'guest@example.com'),
              );
            },
          ),
          ListTile(leading: const Icon(Icons.person_outline, color: AppColors.redColor), title: const Text('Profile'), onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
          }),
        ])),
      ),
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(icon: AppIcons.menuIcon, onPressed: () => _scaffoldKey.currentState?.openDrawer()),
        title: const Text(AppAssets.productsTitle,
            style: AppTextstyle.appBarStyle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              icon: const CartBadge(icon: AppIcons.cartAppBarIcon),
              onPressed: () => AppFunctions.selectNav(1),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SearchField(onChanged: refresh),
          CategoryChips(onChanged: refresh),
          Expanded(child: buildGrid()),
        ],
      ),
    );
  }
}
