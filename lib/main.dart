import 'package:flutter/material.dart';
import 'package:food_delivery_aap/models/cart_item_model.dart';
import 'package:food_delivery_aap/models/order_model.dart';
import 'package:food_delivery_aap/screens/splash_screen.dart';
import 'package:food_delivery_aap/screens/onboarding_screen.dart';
import 'package:food_delivery_aap/screens/home_screen.dart';
import 'package:food_delivery_aap/screens/item_detail_screen.dart';
import 'package:food_delivery_aap/screens/cart_screen.dart';
import 'package:food_delivery_aap/screens/checkout_screen.dart';
import 'package:food_delivery_aap/screens/order_history_screen.dart';
import 'package:food_delivery_aap/screens/account_screen.dart';
import 'package:food_delivery_aap/utils/app_colors.dart';
import 'package:food_delivery_aap/services/cart_service.dart';
import 'package:food_delivery_aap/models/food_item_model.dart';

void main() {
  // SAMPLE CART ITEMS
  CartService.addItem(sampleFoodItems[0], 1);
  CartService.addItem(sampleFoodItems[1], 2);

  // SAMPLE ORDER HISTORY
  CartService.addOrder(
    OrderModel(
      id: '001',
      orderDate: DateTime.now().subtract(const Duration(days: 5)),
      items: [
        CartItemModel(item: sampleFoodItems[2], quantity: 1),
        CartItemModel(item: sampleFoodItems[3], quantity: 3),
      ],
      totalAmount: 2550.0,
      status: 'Completed',
    ),
  );

  CartService.addOrder(
    OrderModel(
      id: '002',
      orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      items: [
        CartItemModel(item: sampleFoodItems[0], quantity: 1),
      ],
      totalAmount: 1250.0,
      status: 'Pending',
    ),
  );

  runApp(const ZaanApp());
}


class ZaanApp extends StatelessWidget {
  const ZaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zaan Food App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(color: AppColors.textDark),
          bodyMedium: TextStyle(color: AppColors.textDark),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/home': (context) => const HomeScreen(),
        '/item_detail': (context) => const ItemDetailScreen(),
        '/cart': (context) => const CartScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/orders': (context) => const OrderHistoryScreen(),
        '/account': (context) => const AccountScreen(),
      },
    );
  }
}
