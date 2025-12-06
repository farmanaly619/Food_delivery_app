import 'food_item_model.dart';

class CartItemModel {
  final FoodItemModel item;
  int quantity;

  CartItemModel({required this.item, this.quantity = 1});
}