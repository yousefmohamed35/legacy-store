import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/data/enums/enums.dart';
import 'package:legacy_store/core/extension/context.dart';
import 'package:legacy_store/core/services/core_utils/screen_util.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../home/presentation/view/widgets/header_title_text.dart';
import '../../../../../home/presentation/view/widgets/product_card.dart';
import '../../../manager/products_cubit/products_cubit.dart';

class RelatedProducts extends StatelessWidget {
  const RelatedProducts({super.key, required this.productId});
  final int productId;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () {
            return SizedBox();
          },
          success: (data, hasMore) {
            return Column(
              children: [
                HeaderTitleText(
                  title: context.locale.relatedProduct,
                  onTap: () {
                    context.pushRoute(
                      ProductsViewRoute(
                        productsSource: ProductsSource.related,
                        id: productId,
                      ),
                    );
                  },
                ),
                10.toHeight.verticalSpace,
                SizedBox(
                  height: 310.toHeight,
                  child: ListView.builder(
                    padding: EdgeInsets.only(
                      left: context.isRtl ? 0 : 16,
                      right: context.isRtl ? 16 : 0,
                    ),
                    itemCount: data.length >= 5 ? 5 : data.length,
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          left: context.isRtl ? 8 : 0,
                          right: context.isRtl ? 0 : 8,
                        ),
                        child: SizedBox(
                          width: 200.toWidth,
                          child: ProductCard(product: data[index]),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
