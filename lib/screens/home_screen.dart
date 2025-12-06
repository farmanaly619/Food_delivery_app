import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../models/food_item_model.dart';
import '../widgets/home_header.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/categories_bar.dart';
import '../widgets/food_list_section.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  void _onBottomNavItemTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index == 1) {
      Navigator.of(context).pushNamed('/orders').then((_) {
        setState(() {});
      });
    } else if (index == 2) {
      Navigator.of(context).pushNamed('/account').then((_) {
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 16.0, bottom: 10.0),
                child: HomeHeader(
                  onCartTap: () {
                    Navigator.of(context).pushNamed('/cart').then((_) {
                      setState(() {});
                    });
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                child: CustomSearchBar(),
              ),
              const CategoriesBar(),
              FoodListSection(
                title: 'For You!',
                items: sampleFoodItems.sublist(0, 3),
                onViewAll: () {
                  print('For You! See All tapped');
                },
              ),
              const SizedBox(height: 10),
              FoodListSection(
                title: 'Popular Food!',
                items: sampleFoodItems.reversed.toList().sublist(0, 3),
                onViewAll: () {
                  print('Popular Food! See All tapped');
                },
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onBottomNavItemTap,
      ),
    );
  }
}