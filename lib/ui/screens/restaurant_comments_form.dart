import 'package:flutter/material.dart';
import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../theme.dart';

class RestaurantCommentForm extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantCommentForm({super.key, required this.restaurant});

  @override
  State<RestaurantCommentForm> createState() => _RestaurantCommentFormState();
}

class _RestaurantCommentFormState extends State<RestaurantCommentForm> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int _stars = 5;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submitComment() {
    if (_formKey.currentState!.validate()) {
      final comment = RestaurantComment(
        stars: _stars,
        feedback: _controller.text.trim(),
      );
      setState(() {
        widget.restaurant.comments.add(comment);
      });
      _controller.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Comment added!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: Text("Comment on ${widget.restaurant.name}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text("How was your dinner?",
                  style: TextStyle(fontSize: 18)),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                value: _stars,
                items: List.generate(
                  5,
                  (i) => DropdownMenuItem(
                    value: i + 1,
                    child: Text('${i + 1} Stars'),
                  ),
                ),
                onChanged: (value) => setState(() => _stars = value!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _controller,
                maxLength: 150,
                decoration: const InputDecoration(
                  labelText: "Any feedback?",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter a comment";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _submitComment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.main,
                ),
                child: const Text("Comment"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
