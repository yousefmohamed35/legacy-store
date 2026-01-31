import 'package:bloc/bloc.dart';
import 'package:legacy_store/feature/checkout/data/repo/checkout_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/data/error/failure/failure.dart';
import '../../../../../core/presentation/widgets/drop_downs/drop_down_item.dart';

part 'dropdown_list_state.dart';
part 'dropdown_list_cubit.freezed.dart';

@injectable
class DropdownListCubit extends Cubit<DropdownListState> {
  final CheckoutRepo _checkoutRepo;
  DropdownListCubit(this._checkoutRepo) : super(DropdownListState.initial());

  Future<void> getCountries() async =>
      _getDropdownList(_checkoutRepo.getCountries());

  Future<void> getStateList(int countryId) async =>
      _getDropdownList(_checkoutRepo.getStateList(countryId));

  Future<void> getCityList(int stateId) async =>
      _getDropdownList(_checkoutRepo.getCityList(stateId));

  Future<void> _getDropdownList(
    Future<Either<Failure, List<GenericDropdownMenuItem<dynamic>>>> target,
  ) async {
    emit(const DropdownListState.loading());
    final result = await target;
    result.fold(
      (failure) => emit(DropdownListState.failed(message: failure.message)),
      (list) => emit(DropdownListState.success(list)),
    );
  }
}
