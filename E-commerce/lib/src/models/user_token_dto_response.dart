// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:ecommerce/src/enuns/role_enum.dart';

class UserTokenDtoResponse {
  final String name;
  final RoleEnum role;
  final String avatar;
  final String email;
  final String password;
  final String taxId;
  final String token;
  UserTokenDtoResponse({
    required this.name,
    required this.role,
    required this.avatar,
    required this.email,
    required this.password,
    required this.taxId,
    required this.token,
  });

  UserTokenDtoResponse copyWith({
    String? name,
    RoleEnum? role,
    String? avatar,
    String? email,
    String? password,
    String? taxId,
    String? token,
  }) {
    return UserTokenDtoResponse(
      name: name ?? this.name,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      email: email ?? this.email,
      password: password ?? this.password,
      taxId: taxId ?? this.taxId,
      token: token ?? this.token,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'role': role..name.toUpperCase(),
      'avatar': avatar,
      'email': email,
      'password': password,
      'taxId': taxId,
      'token': token,
    };
  }

  factory UserTokenDtoResponse.fromMap(Map<String, dynamic> map) {
    return UserTokenDtoResponse(
      name: map['name'] as String,
      role: map['role'] == 'CUSTOMER' ? RoleEnum.CUSTOMER : RoleEnum.SELLER,
      avatar: map['avatar'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      taxId: map['taxId'] as String,
      token: map['token'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserTokenDtoResponse.fromJson(String source) =>
      UserTokenDtoResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserTokenDtoResponse(name: $name, role: $role, avatar: $avatar, email: $email, password: $password, taxId: $taxId, token: $token)';
  }

  @override
  bool operator ==(covariant UserTokenDtoResponse other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.role == role &&
        other.avatar == avatar &&
        other.email == email &&
        other.password == password &&
        other.taxId == taxId &&
        other.token == token;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        role.hashCode ^
        avatar.hashCode ^
        email.hashCode ^
        password.hashCode ^
        taxId.hashCode ^
        token.hashCode;
  }
}
