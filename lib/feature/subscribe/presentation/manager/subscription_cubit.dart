import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/subscribe/data/repo/subscription_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/subscription_request_model.dart';

part 'subscription_state.dart';
part 'subscription_cubit.freezed.dart';

@injectable
class SubscriptionCubit extends Cubit<SubscriptionState> {
  final SubscriptionRepo _subscriptionRepo;
  SubscriptionCubit(this._subscriptionRepo)
    : super(SubscriptionState.initial());

  Future<void> subscribe({
    required SubscriptionRequestModel subscriptionRequestModel,
  }) async {
    emit(SubscriptionState.loading());
    final result = await _subscriptionRepo.subscribe(
      subscriptionRequestModel: subscriptionRequestModel,
    );

    result.fold(
      (failure) {
        emit(SubscriptionState.failure(message: failure.message));
      },
      (_) {
        emit(SubscriptionState.success());
      },
    );
  }
}
