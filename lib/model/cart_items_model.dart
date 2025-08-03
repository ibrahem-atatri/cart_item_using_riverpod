
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'item_model.dart';

class CartItemsModel extends StateNotifier<List<Item>> {
  CartItemsModel() : super([]);


  void addToCart (Item item){
    item.favorite = true;
state = [...state,item];
  }
  void delFromCart (Item item) {
    item.favorite = false;
    state = state.where((element) {
      return element != item;
    },).toList();
  }
}