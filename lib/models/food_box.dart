class FoodBox {
  final String id;
  final String restaurantName;
  final String category;
  final double originalPrice;
  final double discountPercentage;
  final int availableCount;

  const FoodBox({
    required this.id,
    required this.restaurantName,
    required this.category,
    required this.originalPrice,
    required this.discountPercentage,
    required this.availableCount,
  });

  factory FoodBox.fromJson(Map<String, dynamic> json) => FoodBox(
        id: json['id'] as String,
        restaurantName: json['restaurantName'] as String,
        category: json['category'] as String,
        originalPrice: (json['originalPrice'] as num).toDouble(),
        discountPercentage: (json['discountPercentage'] as num).toDouble(),
        availableCount: json['availableCount'] as int,
      );

  double get discountedPrice =>
      originalPrice - (originalPrice * discountPercentage / 100);

  double get savedAmount => originalPrice - discountedPrice;
}
