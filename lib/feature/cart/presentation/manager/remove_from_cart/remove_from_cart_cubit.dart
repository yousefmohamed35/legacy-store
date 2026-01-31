import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/add_to_cart_model.dart';
import '../../../data/repo/cart_repo.dart';

part 'remove_from_cart_state.dart';
part 'remove_from_cart_cubit.freezed.dart';

@injectable
class RemoveFromCartCubit extends Cubit<RemoveFromCartState> {
  final CartRepo _cartRepo;
  RemoveFromCartCubit(this._cartRepo) : super(RemoveFromCartState.initial());

  Future<void> removeFromCart({
    required int cartId,
    required String productId,
    required AddToCartModel body,
  }) async {
    emit(const RemoveFromCartState.loading());
    if (body.quantity == 0) {
      final deleteCart = await _cartRepo.deleteProduct(
        cartId: cartId,
        productId: productId,
      );
      deleteCart.fold(
        (fail) => emit(RemoveFromCartState.failed(message: fail.message)),
        (r) => emit(RemoveFromCartState.success()),
      );
      return;
    }
    await _cartRepo.deleteProduct(cartId: cartId, productId: productId);
    final addToCart = await _cartRepo.addToCart(body);
    addToCart.fold(
      (fail) => emit(RemoveFromCartState.failed(message: fail.message)),
      (r) => emit(RemoveFromCartState.success(message: r)),
    );
  }
}
