import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/home/data/repos/home_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/category_model/category_model.dart';
import '../../data/models/product_model/product_model.dart';
import '../../data/models/sliders/sliders.dart';
part 'home_state.dart';
part 'home_cubit.freezed.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(HomeState.initial());

  Future<void> getHomeData() async {
    emit(const HomeState.loading());

    final categoriesResult = await _homeRepo.getCategories();
    final productsResult = await _homeRepo.getProducts();
    final slidersResult = await _homeRepo.getSliders();

    categoriesResult.fold(
      (failure) {
        emit(HomeState.failed(message: failure.message));
      },
      (categories) {
        productsResult.fold(
          (failure) {
            emit(HomeState.failed(message: failure.message));
          },
          (products) {
            slidersResult.fold(
              (failure) {
                emit(HomeState.failed(message: failure.message));
              },
              (sliders) {
                emit(
                  HomeState.success(
                    categories: categories,
                    products: products,
                    sliders: sliders,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
