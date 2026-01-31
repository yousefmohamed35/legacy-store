import 'package:json_annotation/json_annotation.dart';

part 'settings.g.dart';

@JsonSerializable()
class Settings {
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'logo')
  String? logo;
  @JsonKey(name: 'site_name')
  String? siteName;
  @JsonKey(name: 'contact_address')
  String? contactAddress;
  @JsonKey(name: 'description')
  String? description;
  @JsonKey(name: 'contact_phone')
  String? contactPhone;
  @JsonKey(name: 'contact_email')
  String? contactEmail;
  @JsonKey(name: 'facebook_link')
  String? facebookLink;
  @JsonKey(name: 'twitter_link')
  String? twitterLink;
  @JsonKey(name: 'instagram_link')
  String? instagramLink;
  @JsonKey(name: 'youtube_link')
  String? youtubeLink;
  @JsonKey(name: 'google_plus_link')
  String? googlePlusLink;
  @JsonKey(name: 'linked_link')
  String? linkedLink;
  @JsonKey(name: 'copyright')
  String? copyright;

  Settings({
    this.name,
    this.logo,
    this.siteName,
    this.contactAddress,
    this.description,
    this.contactPhone,
    this.contactEmail,
    this.facebookLink,
    this.twitterLink,
    this.instagramLink,
    this.youtubeLink,
    this.googlePlusLink,
    this.linkedLink,
    this.copyright,
  });

  factory Settings.fromJson(Map<String, dynamic> json) =>
      _$SettingsFromJson(json);

  Map<String, dynamic> toJson() => _$SettingsToJson(this);

  Settings copyWith({
    String? name,
    String? logo,
    String? siteName,
    String? contactAddress,
    String? description,
    String? contactPhone,
    String? contactEmail,
    String? facebookLink,
    String? twitterLink,
    String? instagramLink,
    String? youtubeLink,
    String? googlePlusLink,
    String? linkedLink,
    String? copyright,
  }) {
    return Settings(
      name: name ?? this.name,
      logo: logo ?? this.logo,
      siteName: siteName ?? this.siteName,
      contactAddress: contactAddress ?? this.contactAddress,
      description: description ?? this.description,
      contactPhone: contactPhone ?? this.contactPhone,
      contactEmail: contactEmail ?? this.contactEmail,
      facebookLink: facebookLink ?? this.facebookLink,
      twitterLink: twitterLink ?? this.twitterLink,
      instagramLink: instagramLink ?? this.instagramLink,
      youtubeLink: youtubeLink ?? this.youtubeLink,
      googlePlusLink: googlePlusLink ?? this.googlePlusLink,
      linkedLink: linkedLink ?? this.linkedLink,
      copyright: copyright ?? this.copyright,
    );
  }
}
