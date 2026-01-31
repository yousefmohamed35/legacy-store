part of 'dropdown_list_cubit.dart';

@freezed
abstract class DropdownListState with _$DropdownListState {
  const factory DropdownListState.initial() = _Initial;
  const factory DropdownListState.loading() = _Loading;
  const factory DropdownListState.success(
    List<GenericDropdownMenuItem> dropdownList,
  ) = _Success;
  const factory DropdownListState.failed({required String message}) = _Failed;
}
