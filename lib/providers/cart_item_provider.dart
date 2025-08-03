import 'package:cart_item_using_riverpod/model/cart_items_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartItemsProvider = StateNotifierProvider((ref) => CartItemsModel());
