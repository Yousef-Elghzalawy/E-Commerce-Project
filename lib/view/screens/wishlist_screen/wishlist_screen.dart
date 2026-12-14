import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          title: const Text('My Wishlist',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        body: ValueListenableBuilder<List<ProductModel>>(
          valueListenable: AppVariables.wishlistItems,
          builder: (context, items, _) {
            if (items.isEmpty) {
              return const Center(
                child: Text('Your wishlist is empty',
                    style: TextStyle(color: Colors.white, fontSize: 18)),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, index) => _WishlistItemTile(product: items[index]),
            );
          },
        ),
      );
}

class _WishlistItemTile extends StatelessWidget {
  const _WishlistItemTile({required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 76,
              height: 76,
              child: Image.asset(product.image, fit: BoxFit.contain),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  const SizedBox(height: 5),
                  Text(
                    AppFunctions.formatPrice(product.price),
                    style: const TextStyle(
                        color: AppColors.redColor, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Add to cart',
              onPressed: () {
                AppFunctions.addToCart(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Added ${product.name} to cart')),
                );
              },
              icon: const Icon(Icons.shopping_cart_outlined,
                  color: AppColors.redColor),
            ),
            IconButton(
              tooltip: 'Remove from wishlist',
              onPressed: () => AppFunctions.removeFromWishlist(product),
              icon: const Icon(Icons.delete_outline, color: AppColors.redColor),
            ),
          ],
        ),
      );
}
