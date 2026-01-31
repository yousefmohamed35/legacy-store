import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/checkout/data/models/copoun_request.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/copoun_response_model/copoun_response_model.dart';
import '../../../data/repo/checkout_repo.dart';

part 'copound_state.dart';
part 'copound_cubit.freezed.dart';

@injectable
class CopoundCubit extends Cubit<CopoundState> {
  final CheckoutRepo _checkoutRepo;
  CopoundCubit(this._checkoutRepo) : super(CopoundState.initial());

Future<void> applyCouponCode({
    required CopounRequest copoun,
  }) async {
    emit(CopoundState.loading());
    final result = await _checkoutRepo.applyCouponCode(
      copoun,
    );

    result.fold(
      (failure) {
        emit(CopoundState.failure(message: failure.message));
      },
      (copounResponseModel) {
        emit(CopoundState.success(copounResponseModel: copounResponseModel));
      },
    );
  }
  
}
