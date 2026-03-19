class AuthUserModel
{
  String name;
  String email;
  String phone;
  String uId;
  AuthUserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.uId,
  });
  AuthUserModel.fromJson(Map<String, dynamic> json)
      : name = json['name']?.toString() ?? '',
        email = json['email']?.toString() ?? '',
        phone = json['phone']?.toString() ?? '',
        uId = json['uId']?.toString() ?? '';
  Map<String, dynamic> toMap()
  {
    return
      {
      'name': name,
      'email': email,
      'phone': phone,
      'uId': uId,
    };
  }
  AuthUserModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? uId,
  })
  {
    return AuthUserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      uId: uId ?? this.uId,
    );
  }
}