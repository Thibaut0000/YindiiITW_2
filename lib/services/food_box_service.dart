import '../models/food_box.dart';

class FoodBoxService {
  static const List<Map<String, dynamic>> _mockData = [
    {
      'id': '1',
      'restaurantName': 'Greens & Grains Bangkok',
      'category': 'Healthy',
      'originalPrice': 18.0,
      'discountPercentage': 50.0,
      'availableCount': 3,
    },
    {
      'id': '2',
      'restaurantName': 'Le Petit Croissant',
      'category': 'Bakery',
      'originalPrice': 12.0,
      'discountPercentage': 60.0,
      'availableCount': 5,
    },
    {
      'id': '3',
      'restaurantName': 'Sushi Kai',
      'category': 'Japanese',
      'originalPrice': 25.0,
      'discountPercentage': 40.0,
      'availableCount': 2,
    },
    {
      'id': '4',
      'restaurantName': 'Pad Thai Express',
      'category': 'Thai',
      'originalPrice': 10.0,
      'discountPercentage': 50.0,
      'availableCount': 0,
    },
    {
      'id': '5',
      'restaurantName': 'The Bread Lab',
      'category': 'Bakery',
      'originalPrice': 15.0,
      'discountPercentage': 55.0,
      'availableCount': 4,
    },
    {
      'id': '6',
      'restaurantName': 'Noodle House',
      'category': 'Asian',
      'originalPrice': 14.0,
      'discountPercentage': 45.0,
      'availableCount': 6,
    },
  ];

  Future<List<FoodBox>> fetchBoxes() async {
    await Future.delayed(const Duration(seconds: 1));
    return _mockData.map(FoodBox.fromJson).toList();
  }
}
