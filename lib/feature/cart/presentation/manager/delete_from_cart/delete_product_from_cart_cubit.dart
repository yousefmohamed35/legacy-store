import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/cart/data/repo/cart_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'delete_product_from_cart_state.dart';
part 'delete_product_from_cart_cubit.freezed.dart';

@injectable
class DeleteProductFromCartCubit extends Cubit<DeleteProductFromCartState> {
  final CartRepo _cartRepo;
  DeleteProductFromCartCubit(this._cartRepo)
    : super(DeleteProductFromCartState.initial());
  Future<void> deleteProduct({
    required int cartId,
    required String productId,
  }) async {
    emit(DeleteProductFromCartState.loading());
    final result = await _cartRepo.deleteProduct(
      cartId: cartId,
      productId: productId,
    );
    result.fold(
      (fail) => emit(DeleteProductFromCartState.failed(message: fail.message)),
      (data) => emit(DeleteProductFromCartState.success()),
    );
  }
}
