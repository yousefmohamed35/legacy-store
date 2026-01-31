import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/feature/categories/presentation/view/widgets/categories_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/injection_container.dart';
import '../manager/category_cubit.dart';

@RoutePage()
class CategoriesViewPage extends StatelessWidget {
  const CategoriesViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<CategoryCubit>()..getCategories(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.secondaryLight,
          title: Text(context.locale.categories),
        ),
        body: CategoriesViewBody(),
      ),
    );
  }
}
