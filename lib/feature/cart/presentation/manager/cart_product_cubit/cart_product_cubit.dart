import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/cart/data/repo/cart_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/cart_product_model/cart_product_datum.dart';

part 'cart_product_state.dart';
part 'cart_product_cubit.freezed.dart';

@injectable
class CartProductCubit extends Cubit<CartProductState> {
  final CartRepo _cartRepo;
  CartProductCubit(this._cartRepo) : super(CartProductState.initial());

  Future<void> getCartProducts() async {
    emit(CartProductState.loading());
    final result = await _cartRepo.getCartProducts();
    result.fold(
      (fail) => emit(CartProductState.failed(message: fail.message)),
      (data) => emit(CartProductState.success(data: data.data!)),
    );
  }
}
