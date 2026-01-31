// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionRequestModel _$SubscriptionRequestModelFromJson(
  Map<String, dynamic> json,
) => SubscriptionRequestModel(
  subEmail: json['sub_email'] as String?,
  extraKey: json['extra_key'] as String?,
);

Map<String, dynamic> _$SubscriptionRequestModelToJson(
  SubscriptionRequestModel instance,
) => <String, dynamic>{
  'sub_email': instance.subEmail,
  'extra_key': instance.extraKey,
};
