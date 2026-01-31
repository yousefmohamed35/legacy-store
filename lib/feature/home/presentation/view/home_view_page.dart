import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/presentation/widgets/error_screen.dart';
import 'package:legacy_store/di/injection_container.dart';
import 'package:legacy_store/feature/home/presentation/manager/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/assets.dart';
import 'widgets/home_header.dart';
import 'widgets/home_view_body.dart';

@RoutePage()
class HomeViewPage extends StatelessWidget {
  const HomeViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => locater<HomeCubit>()..getHomeData(),

      child: SafeArea(
        child: Column(
          children: [
            HomeHeader(),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: () {
                    return const SizedBox.shrink();
                  },
                  loading: () => Center(
                    child: Lottie.asset(Assets.assetsLottieFootballAnimation),
                  ),
                  success: (categories, products, sliders) => HomeViewBody(
                    categories: categories,
                    products: products,
                    sliders: sliders,
                  ),
                  failed: (message) =>
                      Center(child: ErrorScreen(message: message)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
