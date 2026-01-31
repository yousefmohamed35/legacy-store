import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/cart/data/models/add_to_cart_model.dart';
import 'package:legacy_store/feature/cart/data/repo/cart_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'add_to_cart_state.dart';
part 'add_to_cart_cubit.freezed.dart';

@injectable
class AddToCartCubit extends Cubit<AddToCartState> {
  final CartRepo _cartRepo;
  AddToCartCubit(this._cartRepo) : super(AddToCartState.initial());

  Future<void> addToCart(AddToCartModel body) async {
    emit(const AddToCartState.loading());
    final response = await _cartRepo.addToCart(body);
    response.fold(
      (fail) => emit(AddToCartState.failed(message: fail.message)),
      (r) => emit( AddToCartState.success(message: r)),
    );
  }
}
