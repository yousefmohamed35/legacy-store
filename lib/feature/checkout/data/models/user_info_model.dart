class UserInfoModel {
  final String name;
  final String phone;
  final String email;

  UserInfoModel({required this.name, required this.phone, required this.email});

  factory UserInfoModel.fromJson(Map<String, dynamic> json) {
    return UserInfoModel(
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
    );
  }
  Map<String, dynamic> toJson() => {
    'name': name,
    'phone': phone,
    'email': email,
  };
}
