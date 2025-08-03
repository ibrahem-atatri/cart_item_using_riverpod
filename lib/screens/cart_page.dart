import 'package:cart_item_using_riverpod/widgets/cart_page_list_item.dart';
import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart'), centerTitle: true),
      body: CartPageListItem(),
    );
  }
}