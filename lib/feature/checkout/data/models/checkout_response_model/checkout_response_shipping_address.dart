import 'package:json_annotation/json_annotation.dart';

part 'checkout_response_shipping_address.g.dart';

@JsonSerializable()
class CheckoutResponseShippingAddress {
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'email')
  String? email;
  @JsonKey(name: 'address')
  String? address;
  @JsonKey(name: 'country')
  String? country;
  @JsonKey(name: 'state')
  String? state;
  @JsonKey(name: 'city')
  String? city;
  @JsonKey(name: 'postal_code')
  dynamic postalCode;
  @JsonKey(name: 'phone')
  String? phone;
  @JsonKey(name: 'phone2')
  dynamic phone2;

  CheckoutResponseShippingAddress({
    this.name,
    this.email,
    this.address,
    this.country,
    this.state,
    this.city,
    this.postalCode,
    this.phone,
    this.phone2,
  });

  factory CheckoutResponseShippingAddress.fromJson(Map<String, dynamic> json) =>
      _$CheckoutResponseShippingAddressFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CheckoutResponseShippingAddressToJson(this);

  CheckoutResponseShippingAddress copyWith({
    String? name,
    String? email,
    String? address,
    String? country,
    String? state,
    String? city,
    dynamic postalCode,
    String? phone,
    dynamic phone2,
  }) {
    return CheckoutResponseShippingAddress(
      name: name ?? this.name,
      email: email ?? this.email,
      address: address ?? this.address,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      phone: phone ?? this.phone,
      phone2: phone2 ?? this.phone2,
    );
  }
}
