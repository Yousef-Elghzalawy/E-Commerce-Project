import 'package:finalproject/model/cart_item_model.dart';
import 'package:finalproject/model/product_model.dart';
import 'package:finalproject/view/screens/product_details_screen/product_details_screen.dart';
import 'package:finalproject/view_model/utils/app_assets.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:flutter/material.dart';

class AppFunctions {
  static List<ProductModel> searchProducts() {
    final searchtext = AppVariables.searchController.text.trim().toLowerCase();
    List<ProductModel> result = [];
    for (var product in AppVariables.products) {
      if (product.name.toLowerCase().contains(searchtext)) {
        result.add(product);
      }
    }
    return result;
  }

  static List<ProductModel> filterByCategory(List<ProductModel> products) {
    if (AppVariables.selectedCategory == AppAssets.allCategory) {
      return products;
    }
    List<ProductModel> result = [];
    for (var product in products) {
      if (product.category == AppVariables.selectedCategory) {
        result.add(product);
      }
    }
    return result;
  }

  static void selectCategory(String category) =>
      AppVariables.selectedCategory = category;

  static void selectNav(int index) =>
      AppVariables.selectedNavIndex.value = index;

  static void _notifyCart() =>
      AppVariables.cartItems.value = [...AppVariables.cartItems.value];

  static void addToCart(ProductModel product, {int quantity = 1}) {
    for (var item in AppVariables.cartItems.value) {
      if (item.product == product) {
        item.quantity += quantity;
        _notifyCart();
        return;
      }
    }
    AppVariables.cartItems.value.add(
      CartItemModel(product: product, quantity: quantity),
    );
    _notifyCart();
  }

  static void openProductDetails(BuildContext context, ProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(product: product),
      ),
    );
  }

  static void increaseQuantity(CartItemModel item) {
    item.quantity++;
    _notifyCart();
  }

  static void decreaseQuantity(CartItemModel item) {
    if (item.quantity > 1) {
      item.quantity--;
      _notifyCart();
    } else {
      removeFromCart(item);
    }
  }

  static void removeFromCart(CartItemModel item) {
    AppVariables.cartItems.value.remove(item);
    _notifyCart();
  }

  static void toggleWishlist(ProductModel product) {
    final list = [...AppVariables.wishlistItems.value];
    if (list.contains(product)) {
      list.remove(product);
    } else {
      list.add(product);
    }
    AppVariables.wishlistItems.value = list;
  }

  static bool isWishlisted(ProductModel product) {
    return AppVariables.wishlistItems.value.contains(product);
  }

  static void removeFromWishlist(ProductModel product) {
    final list = [...AppVariables.wishlistItems.value];
    list.remove(product);
    AppVariables.wishlistItems.value = list;
  }

  static int cartCount() =>
      AppVariables.cartItems.value.fold(0, (sum, i) => sum + i.quantity);

  static String formatPrice(double price) => '\$${price.toStringAsFixed(2)}';
}
