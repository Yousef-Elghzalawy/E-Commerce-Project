import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => AppFunctions.openProductDetails(context, product),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Hero(
                      tag: 'product_${product.name}',
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: ElevatedButton(
                      onPressed: () => AppFunctions.addToCart(product),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.fieldColor,
                        shape: const CircleBorder(),
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(34, 34),
                      ),
                      child: AppIcons.cartAddIcon,
                    ),
                  ),
                  Align(
                    alignment: Alignment.topLeft,
                    child: ValueListenableBuilder<List<ProductModel>>(
                      valueListenable: AppVariables.wishlistItems,
                      builder: (context, wishlist, _) {
                        final isFav = wishlist.contains(product);
                        return ElevatedButton(
                          onPressed: () => AppFunctions.toggleWishlist(product),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.fieldColor,
                            shape: const CircleBorder(),
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(34, 34),
                          ),
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? AppColors.redColor : AppColors.blackColor,
                            size: 18,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Text(product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextstyle.productNameStyle),
            Text(AppFunctions.formatPrice(product.price),
                style: AppTextstyle.productPriceStyle),
            Row(
              children: [
                AppIcons.starIcon,
                const SizedBox(width: 4),
                Text(
                  '${product.rating}',
                  style: AppTextstyle.productRatingStyle,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
