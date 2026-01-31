class CheckoutRequest {
  String? tempUserId;
  String? name;
  String? email;
  String? phone;
  String? countryId;
  String? stateId;
  String? cityId;
  String? address;
  String? paymentOption;

  CheckoutRequest({
    this.tempUserId,
    this.name,
    this.email,
    this.phone,
    this.countryId,
    this.stateId,
    this.cityId,
    this.address,
    this.paymentOption,
  });

  factory CheckoutRequest.fromJson(Map<String, dynamic> json) {
    return CheckoutRequest(
      tempUserId: json['temp_user_id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      countryId: json['country_id'] as String?,
      stateId: json['state_id'] as String?,
      cityId: json['city_id'] as String?,
      address: json['address'] as String?,
      paymentOption: json['payment_option'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'temp_user_id': tempUserId,
    'name': name,
    'email': email,
    'phone': phone,
    'country_id': countryId,
    'state_id': stateId,
    'city_id': cityId,
    'address': address,
    'payment_option': paymentOption,
  };

  CheckoutRequest copyWith({
    String? tempUserId,
    String? name,
    String? email,
    String? phone,
    String? countryId,
    String? stateId,
    String? cityId,
    String? address,
    String? paymentOption,
  }) {
    return CheckoutRequest(
      tempUserId: tempUserId ?? this.tempUserId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      countryId: countryId ?? this.countryId,
      stateId: stateId ?? this.stateId,
      cityId: cityId ?? this.cityId,
      address: address ?? this.address,
      paymentOption: paymentOption ?? this.paymentOption,
    );
  }
}
