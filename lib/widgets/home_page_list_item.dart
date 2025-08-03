import 'package:cart_item_using_riverpod/model/item_model.dart';
import 'package:cart_item_using_riverpod/providers/cart_item_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePageListItem extends ConsumerWidget {
  HomePageListItem({required this.item});
  Item item;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItem = ref.watch(cartItemsProvider);
    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: item.itemColor),
            ),
            SizedBox(width: 20),
            Text(item.title),
            Spacer(flex: 1),
            IconButton(
              onPressed: () {
                if (cartItem.contains(item)== false) {
                  ref.read(cartItemsProvider.notifier).addToCart(item);

                  // cart.cartItem.last.favorite = true;
                } else {
                  ref.read(cartItemsProvider.notifier).delFromCart(item);
                  // cart.cartItem.last.favorite = false;
                }
              },
              icon:cartItem.contains(item) ? Icon(Icons.check, color: Colors.teal)
                      : Icon(Icons.add_shopping_cart, color: Colors.teal),
            ),
          ],
        ),
        Divider(color: Colors.grey[300]),
      ],
    );
  }
}
