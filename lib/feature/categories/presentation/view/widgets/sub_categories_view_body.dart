import 'package:flutter/material.dart';

import 'categories_card.dart';

class SubCategoriesViewBody extends StatelessWidget {
  const SubCategoriesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: .72,
      ),
      itemBuilder: (_, index) {
        // return CategoriesCard();
      },
    );
  }
}
