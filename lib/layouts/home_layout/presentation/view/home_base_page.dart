import 'package:auto_route/auto_route.dart';
import 'package:legacy_store/core/services/navigation/app_router.dart';
import 'package:flutter/material.dart';
import '../../../../core/presentation/widgets/custom_navigation_bar.dart';

@RoutePage()
class HomeBasePage extends StatelessWidget {
  const HomeBasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: [HomeViewRoute(), CategoriesViewRoute(), SettingsViewRoute()],
      lazyLoad: true,
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        int selectedIndex = tabsRouter.activeIndex;
        return Scaffold(
          body: child,
          bottomNavigationBar: CustomNavigationBar(
            selectedIndex: selectedIndex,
            tabsRouter: tabsRouter,
          ),
        );
      },
    );
  }
}
