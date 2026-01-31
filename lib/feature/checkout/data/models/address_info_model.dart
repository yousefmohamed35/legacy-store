class AddressInfoModel {
  final String address;
  final String countryId;
  final String stateId;
  final String cityId;
  final int cost;

  AddressInfoModel({
    required this.address,
    required this.countryId,
    required this.stateId,
    required this.cityId,
    required this.cost,
  });

  factory AddressInfoModel.fromJson(Map<String, dynamic> json) {
    return AddressInfoModel(
      cost: json['cost'],
      address: json['address'],
      countryId: json['country_id'],
      stateId: json['state_id'],
      cityId: json['city_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'cost': cost,
      'address': address,
      'country_id': countryId,
      'state_id': stateId,
      'city_id': cityId,
    };
  }
}
