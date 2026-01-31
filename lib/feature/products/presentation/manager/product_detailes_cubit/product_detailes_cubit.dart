import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/product_detailes_model/product_detailes_model.dart';
import '../../../data/repos/product_repo.dart';

part 'product_detailes_state.dart';
part 'product_detailes_cubit.freezed.dart';

@injectable
class ProductDetailesCubit extends Cubit<ProductDetailesState> {
  final ProductRepo _productRepo;
  ProductDetailesCubit(this._productRepo)
    : super(ProductDetailesState.initial());

  Future<void> getProductDetails({required int id}) async {
    emit(ProductDetailesState.loading());
    final result = await _productRepo.getProductDetails(id: id);
    result.fold(
      (fail) => emit(ProductDetailesState.failed(message: fail.message)),
      (product) => emit(ProductDetailesState.success(data: product)),
    );
  }
}
