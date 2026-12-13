import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_icons.dart';
import 'package:finalproject/view_model/utils/app_textstyle.dart';
import 'package:flutter/material.dart';

class ProductInfoWidget extends StatelessWidget {
  final ProductModel product;

  const ProductInfoWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(product.name, style: AppTextstyle.detailsNameStyle),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                AppIcons.starIcon,
                const SizedBox(width: 4),
                Text('${product.rating}', style: AppTextstyle.detailsRatingStyle),
              ],
            ),
            Row(
              children: [
                Text('${AppAssets.byText} ${product.supplier}',
                    style: AppTextstyle.detailsSupplierStyle),
                const SizedBox(width: 4),
                AppIcons.verifiedIcon,
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(AppFunctions.formatPrice(product.price),
            style: AppTextstyle.detailsPriceStyle),
      ],
    );
  }
}
