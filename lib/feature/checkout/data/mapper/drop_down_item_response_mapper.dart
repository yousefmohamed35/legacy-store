import '../../../../core/presentation/widgets/drop_downs/drop_down_item.dart';
import '../models/state_list_response/generic_dropdown_list_model.dart';

extension DropdownItemResponseModelMapper on DropdownItemResponseModel {
  GenericDropdownMenuItem toEntity() => GenericDropdownMenuItem(
    title: name ?? "",
    value: id ?? 0,
    cost: cost ?? 0,
  );
}
