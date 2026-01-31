// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Settings _$SettingsFromJson(Map<String, dynamic> json) => Settings(
  name: json['name'] as String?,
  logo: json['logo'] as String?,
  siteName: json['site_name'] as String?,
  contactAddress: json['contact_address'] as String?,
  description: json['description'] as String?,
  contactPhone: json['contact_phone'] as String?,
  contactEmail: json['contact_email'] as String?,
  facebookLink: json['facebook_link'] as String?,
  twitterLink: json['twitter_link'] as String?,
  instagramLink: json['instagram_link'] as String?,
  youtubeLink: json['youtube_link'] as String?,
  googlePlusLink: json['google_plus_link'] as String?,
  linkedLink: json['linked_link'] as String?,
  copyright: json['copyright'] as String?,
);

Map<String, dynamic> _$SettingsToJson(Settings instance) => <String, dynamic>{
  'name': instance.name,
  'logo': instance.logo,
  'site_name': instance.siteName,
  'contact_address': instance.contactAddress,
  'description': instance.description,
  'contact_phone': instance.contactPhone,
  'contact_email': instance.contactEmail,
  'facebook_link': instance.facebookLink,
  'twitter_link': instance.twitterLink,
  'instagram_link': instance.instagramLink,
  'youtube_link': instance.youtubeLink,
  'google_plus_link': instance.googlePlusLink,
  'linked_link': instance.linkedLink,
  'copyright': instance.copyright,
};
