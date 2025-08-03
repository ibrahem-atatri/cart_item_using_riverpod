import 'dart:math';
import 'package:cart_item_using_riverpod/model/item_model.dart';
import 'package:cart_item_using_riverpod/screens/cart_page.dart';
import 'package:cart_item_using_riverpod/widgets/home_page_list_item.dart';
import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});
  List<Item> shopItems = List.generate(30, (index) {
    return Item(
      title: 'card $index',
      itemColor: Color.fromRGBO(
        Random().nextInt(255),
        Random().nextInt(255),
        Random().nextInt(255),
        1,
      ),
    );
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shop'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart, color: Colors.teal[300]),
          ),
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: shopItems.length,
          itemBuilder: (context, index) {
            return HomePageListItem(item: shopItems[index]); // reference cloning when send an argument to widget
          },
        ),
      ),
    );
  }
}
