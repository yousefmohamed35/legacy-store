import 'package:flutter/material.dart';

class ProducetLoading extends StatelessWidget {
  const ProducetLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(
        2,
        (index) => Container(
          height: 180,
          width: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.grey.shade300,
          ),
        ),
      ),
    );
  }
}
