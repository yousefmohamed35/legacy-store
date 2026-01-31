import 'package:flutter/material.dart';

class RatingWidgets extends StatelessWidget {
  const RatingWidgets({super.key, required this.rating});
  final String rating;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star, size: 18, color: Colors.amber),
        const SizedBox(width: 4),

        Text(
          rating,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
