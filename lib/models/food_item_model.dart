class FoodItemModel {
  final String id;
  final String name;
  final String price;
  final String description;
  final double rating;
  final String imageUrl;
  final String imageType; // 'network' or 'asset'
  final double basePriceValue;

  FoodItemModel({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.rating,
    required this.imageUrl,
    this.imageType = 'network', // default to network
  }) : basePriceValue =
           double.tryParse(price.replaceAll(RegExp(r'[Rs./-]'), '')) ?? 0.0;
}

// Use the same download.jpg for all food items
final List<FoodItemModel> sampleFoodItems = [
  FoodItemModel(
    id: '1',
    name: 'Chinese Rice',
    price: 'Rs.1200/-',
    description:
        'Freshly prepared Chinese Rice with mixed vegetables and chicken.',
    rating: 5.0,
    imageUrl: 'assets/download.jpg', // Same image for all
    imageType: 'asset',
  ),
  FoodItemModel(
    id: '2',
    name: 'Spicy Chicken',
    price: 'Rs.1500/-',
    description: 'Fiery grilled chicken marinated in exclusive spicy sauces.',
    rating: 4.5,
    imageUrl: 'assets/download.jpg', // Same image for all
    imageType: 'asset',
  ),
  FoodItemModel(
    id: '3',
    name: 'Biryani Delight',
    price: 'Rs.900/-',
    description:
        'Aromatic basmati rice cooked with tender meat and exotic spices.',
    rating: 5.0,
    imageUrl: 'assets/download.jpg', // Same image for all
    imageType: 'asset',
  ),
  FoodItemModel(
    id: '4',
    name: 'Zinger Burger',
    price: 'Rs.550/-',
    description: 'Crispy zinger fillet with fresh lettuce and mayo.',
    rating: 4.0,
    imageUrl: 'assets/download.jpg', // Same image for all
    imageType: 'asset',
  ),
];
