import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/utilities/theme/app_colors.dart';
import 'package:legacy_store/feature/products/presentation/view/widgets/products_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/data/enums/enums.dart';
import '../../../../di/injection_container.dart';
import '../manager/products_cubit/products_cubit.dart';

@RoutePage()
class ProductsViewPage extends StatelessWidget {
  const ProductsViewPage({super.key, required this.productsSource, this.id});
  final ProductsSource productsSource;
  final int? id;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          locater<ProductsCubit>()
            ..getProducts(productsSource: productsSource, id: id),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.secondaryLight,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: AppColors.background),
            onPressed: () => context.pop(),
          ),
          title: Text(
            context.locale.ourProducts,
            style: TextStyle(color: AppColors.background),
          ),
        ),
        body: ProductsViewBody(productsSource: productsSource, id: id),
      ),
    );
  }
}
