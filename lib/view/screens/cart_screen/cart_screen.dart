import 'package:finalproject/model/cart_item_model.dart';
import 'package:finalproject/view_model/utils/app_functions.dart';
import 'package:finalproject/view_model/utils/app_variables.dart';
import 'package:finalproject/view_model/utils/app_colors.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.backgroundColor,
    appBar: AppBar(backgroundColor: AppColors.backgroundColor, title: const Text('My Cart', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
    body: ValueListenableBuilder<List<CartItemModel>>(
      valueListenable: AppVariables.cartItems,
      builder: (context, items, _) {
        if (items.isEmpty) return const Center(child: Text('Your cart is empty', style: TextStyle(color: Colors.white, fontSize: 18)));
        final total = items.fold<double>(0, (sum, item) => sum + item.product.price * item.quantity);
        return Column(children: [
          Expanded(child: ListView.separated(padding: const EdgeInsets.all(16), itemCount: items.length, separatorBuilder: (_, _) => const SizedBox(height: 12), itemBuilder: (_, index) => _CartItemTile(item: items[index]))),
          SafeArea(top: false, child: Container(padding: const EdgeInsets.fromLTRB(20, 16, 20, 16), color: AppColors.whiteColor, child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text(AppFunctions.formatPrice(total), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.redColor))]),
            const SizedBox(height: 14),
            SizedBox(width: double.infinity, height: 52, child: ElevatedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment will be available after Firebase setup.'))), style: ElevatedButton.styleFrom(backgroundColor: AppColors.redColor, foregroundColor: Colors.white), child: const Text('Proceed to checkout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)))),
          ]))),
        ]);
      },
    ),
  );
}

class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});
  final CartItemModel item;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: Row(children: [
    SizedBox(width: 76, height: 76, child: Image.asset(item.product.image, fit: BoxFit.contain)), const SizedBox(width: 12),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(item.product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      const SizedBox(height: 5), Text(AppFunctions.formatPrice(item.product.price), style: const TextStyle(color: AppColors.redColor, fontWeight: FontWeight.w600)),
      Row(children: [IconButton(onPressed: () => AppFunctions.decreaseQuantity(item), icon: const Icon(Icons.remove_circle_outline), visualDensity: VisualDensity.compact), Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold)), IconButton(onPressed: () => AppFunctions.increaseQuantity(item), icon: const Icon(Icons.add_circle_outline), visualDensity: VisualDensity.compact)]),
    ])),
    IconButton(tooltip: 'Remove item', onPressed: () => AppFunctions.removeFromCart(item), icon: const Icon(Icons.delete_outline, color: AppColors.redColor)),
  ]));
}
