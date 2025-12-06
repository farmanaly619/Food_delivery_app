import 'package:flutter/material.dart';
import 'package:food_delivery_aap/utils/app_colors.dart';
import '../models/food_item_model.dart';
import 'food_item_card.dart';

class FoodListSection extends StatelessWidget {
  final String title;
  final List<FoodItemModel> items;
  final VoidCallback onViewAll;

  const FoodListSection({
    super.key,
    required this.title,
    required this.items,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                ),
              ),
              GestureDetector(
                onTap: onViewAll,
                child: const Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 270, // Fixed height to prevent overflow
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20.0, right: 20.0),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return FoodItemCard(item: items[index]);
            },
          ),
        ),
      ],
    );
  }
}