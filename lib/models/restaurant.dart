import 'restaurant_type.dart';
import 'restaurant_comment.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    this.comments = const [],
  });

  double get averageRating {
    if (comments.isEmpty) return 0.0;
    final totalStars = comments.map((c) => c.stars).reduce((a, b) => a + b);
    return totalStars / comments.length;
  }
}
