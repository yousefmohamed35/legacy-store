import 'package:legacy_store/feature/categories/presentation/manager/category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/presentation/widgets/error_screen.dart';
import '../../../../../core/utilities/theme/app_colors.dart';
import 'categories_card.dart';

class CategoriesViewBody extends StatelessWidget {
  const CategoriesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () {
            return const SizedBox.shrink();
          },
          loading: () => GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 5,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: .72,
            ),
            itemBuilder: (_, index) {
              return Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: 180,
                  width: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.grey.shade300,
                  ),
                ),
              );
            },
          ),
          success: (categories) => ListView.builder(
            padding: EdgeInsets.only(top: 16),
            itemCount: categories.data?.length,
            itemBuilder: (context, index) {
              return CategoriesCard(
                category: categories.data![index],
                gradient: GradientsList.random(),
                isLeft: index % 2 == 0,
              );
            },
          ),
          failed: (message) => ErrorScreen(message: message),
        );
      },
    );
  }
}
