import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/view/screens/product_details_screen/components/product_description_widget.dart';
import 'package:finalproject/view/screens/product_details_screen/components/product_image_widget.dart';
import 'package:finalproject/view/screens/product_details_screen/components/product_info_widget.dart';
import 'package:finalproject/view/screens/product_details_screen/components/quantity_selector_widget.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_button_style.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: AppColors.whiteColor,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: AppIcons.backIcon,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductImageWidget(
                    product: product,
                    topSpace: MediaQuery.of(context).padding.top + 56,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        ProductInfoWidget(product: product),
                        const SizedBox(height: 20),
                        DescriptionWidget(
                          description: product.description,
                          features: product.features,
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pinned bottom bar: quantity + button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  QuantitySelector(
                    quantity: _quantity,
                    onIncrease: () {
                      setState(() {
                        _quantity++;
                      });
                    },
                    onDecrease: () {
                      if (_quantity > 1) {
                        setState(() {
                          _quantity--;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        AppFunctions.addToCart(
                          widget.product,
                          quantity: _quantity,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Added $_quantity ${widget.product.name} to cart.'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: AppButtonstyle.addToCartButtonStyle,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppIcons.cartButtonIcon,
                          const SizedBox(width: 8),
                          const Text(
                            AppAssets.addToCartText,
                            style: AppTextstyle.addToCartButtonStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
