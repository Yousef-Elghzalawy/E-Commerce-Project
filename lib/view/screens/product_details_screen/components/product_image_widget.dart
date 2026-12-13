import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ProductImageWidget extends StatelessWidget {
  final ProductModel product;
  final double topSpace;

  const ProductImageWidget({
    super.key,
    required this.product,
    required this.topSpace,
  });
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      height: screenHeight * 0.5,
      child: Padding(
        padding: EdgeInsets.fromLTRB(40, topSpace, 40, 10),
        child: Hero(
          tag: 'product_${product.name}',
          child: Image.asset(
            product.image,
            alignment: Alignment.center,
            fit: BoxFit.contain,
            color: AppColors.detailsBackgroundColor,
            colorBlendMode: BlendMode.multiply,
          ),
        ),
      ),
    );
  }
}
