import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../services/cart_service.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double total = CartService.total;
    final String totalPriceString = 'Rs.${total.toStringAsFixed(0)}/-';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.accentBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.textDark, size: 20),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.lightBackground,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.primary.withOpacity(0.5)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on, color: AppColors.primary, size: 24),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Delivery Address:',
                                style: TextStyle(fontSize: 12, color: AppColors.textLight),
                              ),
                              Text(
                                'Gilgit, Pakistan - Near City Center Mall',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.edit, color: AppColors.textLight),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Payment Method',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildPaymentMethodTile(
                    icon: Icons.credit_card_rounded,
                    title: 'Credit/Debit Card',
                    trailing: '**** 1234',
                    isSelected: true,
                  ),
                  _buildPaymentMethodTile(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'Cash on Delivery',
                    trailing: '',
                    isSelected: false,
                  ),
                  _buildPaymentMethodTile(
                    icon: Icons.paypal_outlined,
                    title: 'Paypal',
                    trailing: '',
                    isSelected: false,
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Order Summary',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildPriceRow('Subtotal', 'Rs.${CartService.subtotal.toStringAsFixed(0)}/-', false),
                  _buildPriceRow('Delivery Fee', 'Rs.${CartService.deliveryFee.toStringAsFixed(0)}/-', false),
                  _buildPriceRow('Discount', 'Rs.${CartService.discount.toStringAsFixed(0)}/-', false),
                  const Divider(color: AppColors.borderLight, height: 25),
                  _buildPriceRow('Total Amount', totalPriceString, true),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
          _buildPayButton(context, totalPriceString),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodTile({
    required IconData icon,
    required String title,
    required String trailing,
    required bool isSelected,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.lightBackground : AppColors.accentBackground,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.borderLight,
          width: isSelected ? 2.0 : 1.0,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                if (trailing.isNotEmpty)
                  Text(
                    trailing,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight,
                    ),
                  ),
              ],
            ),
          ),
          Icon(
            isSelected ? Icons.check_circle : Icons.circle_outlined,
            color: isSelected ? AppColors.primary : AppColors.textLight,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, bool isTotal) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: isTotal ? AppColors.textDark : AppColors.textLight,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              color: isTotal ? AppColors.primary : AppColors.textDark,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayButton(BuildContext context, String totalPrice) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
      decoration: BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: AppColors.textLight.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            CartService.checkout();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Order Placed Successfully!'),
                backgroundColor: AppColors.success,
                duration: Duration(seconds: 3),
              ),
            );
            Navigator.of(context).pushNamedAndRemoveUntil('/home', (Route<dynamic> route) => false);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: CartService.items.isEmpty ? AppColors.textLight : AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 5,
          ),
          child: Text(
            'Pay Now | $totalPrice',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.background,
            ),
          ),
        ),
      ),
    );
  }
}