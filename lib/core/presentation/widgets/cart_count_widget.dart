import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';

import '../../../feature/cart/presentation/manager/cart_count/cart_count_cubit.dart';
import '../../utilities/theme/app_colors.dart';

class CartCountWidget extends StatelessWidget {
  const CartCountWidget({super.key, this.onTap, this.color});
  final void Function()? onTap;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCountCubit, CartCountState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (count) {
            if (count == 0) {
              return InkWell(
                onTap: onTap,
                child: Icon(
                  PhosphorIcons.shopping_bag,
                  color: color ?? AppColors.primaryColor,
                ),
              );
            }

            return Badge.count(
              count: count,
              child: InkWell(
                onTap: onTap,
                child: Icon(
                  PhosphorIcons.shopping_bag,
                  color: color ?? AppColors.primaryColor,
                ),
              ),
            );
          },
          orElse: () => const SizedBox(),
        );
      },
    );
  }
}
