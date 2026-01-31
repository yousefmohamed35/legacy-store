import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:flutter/material.dart';

import '../../../../core/utilities/theme/app_colors.dart';
import 'widgets/sub_categories_view_body.dart';

@RoutePage()
class SubCategoriesViewPage extends StatelessWidget {
  const SubCategoriesViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text(context.locale.subCategories),
      ),
      body: SubCategoriesViewBody(),
    );
  }
}
