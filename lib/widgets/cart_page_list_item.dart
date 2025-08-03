import 'package:cart_item_using_riverpod/providers/cart_item_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartPageListItem extends ConsumerWidget {
   CartPageListItem();

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final cartItem = ref.watch(cartItemsProvider);
    return  ListView.builder(
          itemCount: cartItem.length,
          itemBuilder: (context, index) {
            final item = cartItem[index];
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

                        ref.read(cartItemsProvider.notifier).delFromCart(item);
                        // cart.cartItem.last.favorite = false;
                      },
                      icon: Icon(Icons.check, color: Colors.teal),
                    ),
                  ],
                ),
                Divider(color: Colors.grey[300]),
              ],
            );
          },
        );

  }
}
