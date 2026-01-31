// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_response_shipping_address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CheckoutResponseShippingAddress _$CheckoutResponseShippingAddressFromJson(
  Map<String, dynamic> json,
) => CheckoutResponseShippingAddress(
  name: json['name'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  country: json['country'] as String?,
  state: json['state'] as String?,
  city: json['city'] as String?,
  postalCode: json['postal_code'],
  phone: json['phone'] as String?,
  phone2: json['phone2'],
);

Map<String, dynamic> _$CheckoutResponseShippingAddressToJson(
  CheckoutResponseShippingAddress instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'address': instance.address,
  'country': instance.country,
  'state': instance.state,
  'city': instance.city,
  'postal_code': instance.postalCode,
  'phone': instance.phone,
  'phone2': instance.phone2,
};
