// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UsuarioModel {
  final String name;
  final String role;
  final String avatar;
  final String email;
  final String password;
  final String taxId;
  UsuarioModel({
    required this.name,
    required this.role,
    required this.avatar,
    required this.email,
    required this.password,
    required this.taxId,
  });

  UsuarioModel copyWith({
    String? name,
    String? role,
    String? avatar,
    String? email,
    String? password,
    String? taxId,
  }) {
    return UsuarioModel(
      name: name ?? this.name,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      email: email ?? this.email,
      password: password ?? this.password,
      taxId: taxId ?? this.taxId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'role': role,
      'avatar': avatar,
      'email': email,
      'password': password,
      'taxId': taxId,
    };
  }

  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      name: map['name'] ?? "",
      role: map['role'] ?? "",
      avatar: map['avatar'] ?? "",
      email: map['email'] ?? "",
      password: map['password'] ?? "",
      taxId: map['taxId'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioModel.fromJson(String source) =>
      UsuarioModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UsuarioModel(name: $name, role: $role, avatar: $avatar, email: $email, password: $password, taxId: $taxId)';
  }

  @override
  bool operator ==(covariant UsuarioModel other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.role == role &&
        other.avatar == avatar &&
        other.email == email &&
        other.password == password &&
        other.taxId == taxId;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        role.hashCode ^
        avatar.hashCode ^
        email.hashCode ^
        password.hashCode ^
        taxId.hashCode;
  }
}
