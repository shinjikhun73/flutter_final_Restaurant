import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/restaurant_type.dart';
import '../theme.dart';
import 'restaurant_comments_view.dart';

class RestaurantsView extends StatefulWidget {
  final List<Restaurant> restaurants;

  const RestaurantsView({super.key, required this.restaurants});

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool onlyKhmer = false;

  @override
  Widget build(BuildContext context) {
    final list = onlyKhmer
        ? widget.restaurants
              .where((r) => r.type == RestaurantType.khmer)
              .toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          CheckboxListTile(
            title: const Text("Show only Khmer Restaurant"),
            value: onlyKhmer,
            onChanged: (value) {
              setState(() {
                onlyKhmer = value ?? false;
              });
            },
          ),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                final restaurant = list[index];
                return ListTile(
                  title: Text(restaurant.name),
                  subtitle: Text(
                    'Rating: ${restaurant.averageRating.toStringAsFixed(1)}',
                  ),
                  trailing: Chip(
                    label: Text(restaurant.type.name.toUpperCase()),
                    backgroundColor: restaurant.type.color,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            RestaurantDetailView(restaurant: restaurant),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
