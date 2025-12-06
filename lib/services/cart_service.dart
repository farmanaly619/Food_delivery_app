import 'package:food_delivery_aap/models/food_item_model.dart';
import '../models/cart_item_model.dart';
import '../models/order_model.dart';

class CartService {
  static final List<CartItemModel> _cartItems = [];
  static final List<OrderModel> _orderHistory = [];

  static const double deliveryFee = 50.0;
  static const double discount = 0.0;

  // Public getters
  static List<CartItemModel> get items => _cartItems;
  static List<OrderModel> get history => _orderHistory.reversed.toList();

  // Add items to cart
  static void addItem(FoodItemModel item, int quantity) {
    final existingIndex = _cartItems.indexWhere((ci) => ci.item.id == item.id);
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(CartItemModel(item: item, quantity: quantity));
    }
  }

  // Update quantity
  static void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }
    final index = _cartItems.indexWhere((ci) => ci.item.id == itemId);
    if (index >= 0) {
      _cartItems[index].quantity = newQuantity;
    }
  }

  // Remove item
  static void removeItem(String itemId) {
    _cartItems.removeWhere((ci) => ci.item.id == itemId);
  }

  // Subtotal
  static double get subtotal {
    return _cartItems.fold(
      0.0,
      (sum, item) => sum + (item.item.basePriceValue * item.quantity),
    );
  }

  // Total
  static double get total {
    return subtotal + deliveryFee - discount;
  }

  // Add order (NEW function)
  static void addOrder(OrderModel order) {
    _orderHistory.add(order);
  }

  // Checkout
  static void checkout() {
    if (_cartItems.isEmpty) return;
    final newOrder = OrderModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      orderDate: DateTime.now(),
      items: List<CartItemModel>.from(_cartItems),
      totalAmount: total,
      status: 'Completed',
    );
    _orderHistory.add(newOrder);
    _cartItems.clear();
  }
}
