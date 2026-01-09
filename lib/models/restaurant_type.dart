import 'package:flutter/material.dart';

enum RestaurantType { khmer, french, italian, mexican, streetfood }

extension RestaurantTypeExtension on RestaurantType {
  String get name => toString().split('.').last;

  Color get color {
    switch (this) {
      case RestaurantType.khmer:
        return Color.fromARGB(255, 58, 206, 193);
      case RestaurantType.french:
        return Colors.blue;
      case RestaurantType.italian:
        return Color.fromARGB(255, 50, 190, 22);
      case RestaurantType.mexican:
        return Color.fromARGB(171, 187, 59, 27);
      case RestaurantType.streetfood:
        return Color.fromARGB(255, 243, 212, 33);
    }
  }
}
