import 'cart_item_model.dart';

class OrderModel {
  final String id;
  final DateTime orderDate;
  final List<CartItemModel> items;
  final double totalAmount;
  final String status;

  OrderModel({
    required this.id,
    required this.orderDate,
    required this.items,
    required this.totalAmount,
    required this.status,
  });

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
}