import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/home/data/repos/home_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../home/data/models/category_model/category_model.dart';

part 'category_state.dart';
part 'category_cubit.freezed.dart';

@injectable
class CategoryCubit extends Cubit<CategoryState> {
  final HomeRepo _homeRepo;
  CategoryCubit(this._homeRepo) : super(CategoryState.initial());

  Future<void> getCategories() async {
    emit(CategoryState.loading());
    final result = await _homeRepo.getCategories();
    result.fold(
      (fail) => emit(CategoryState.failed(message: fail.message)),
      (categories) => emit(CategoryState.success(categories: categories)),
    );
  }
}
