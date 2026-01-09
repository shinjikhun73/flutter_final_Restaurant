import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../theme.dart';
import 'restaurant_comments_form.dart';

class RestaurantDetailView extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantDetailView({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: Text(restaurant.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Address: ${restaurant.address}",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Type: ${restaurant.type.name.toUpperCase()}",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Rating: ${restaurant.averageRating.toStringAsFixed(1)}",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text("Comments:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: restaurant.comments.length,
                itemBuilder: (context, index) {
                  final comment = restaurant.comments[index];
                  return Card(
                    child: ListTile(
                      title: Text(comment.feedback),
                      subtitle: Text('${comment.stars} Stars'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        RestaurantCommentForm(restaurant: restaurant),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.main,
              ),
              child: const Text("Add Comment"),
            ),
          ],
        ),
      ),
    );
  }
}
