// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UsuarioRegistroDtoRequest {
  final String name;
  final bool role;
  final String avatar;
  final String email;
  final String password;
  final String taxId;
  final String nomeLoja;
  UsuarioRegistroDtoRequest({
    required this.name,
    required this.role,
    required this.avatar,
    required this.email,
    required this.password,
    required this.taxId,
    required this.nomeLoja,
  });

  UsuarioRegistroDtoRequest copyWith({
    String? name,
    bool? role,
    String? avatar,
    String? email,
    String? password,
    String? taxId,
    String? nomeLoja,
  }) {
    return UsuarioRegistroDtoRequest(
      name: name ?? this.name,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      email: email ?? this.email,
      password: password ?? this.password,
      taxId: taxId ?? this.taxId,
      nomeLoja: nomeLoja ?? this.nomeLoja,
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
      'nomeLoja': nomeLoja,
    };
  }

  factory UsuarioRegistroDtoRequest.fromMap(Map<String, dynamic> map) {
    return UsuarioRegistroDtoRequest(
      name: map['name'] ?? "",
      role: map['role'] ?? true,
      avatar: map['avatar'] ?? "",
      email: map['email'] ?? "",
      password: map['password'] ?? "",
      taxId: map['taxId'] ?? "",
      nomeLoja: map['nomeLoja'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioRegistroDtoRequest.fromJson(String source) =>
      UsuarioRegistroDtoRequest.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'UsuarioRegistroDtoRequest(name: $name, role: $role, avatar: $avatar, email: $email, password: $password, taxId: $taxId, nomeLoja: $nomeLoja)';
  }

  @override
  bool operator ==(covariant UsuarioRegistroDtoRequest other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.role == role &&
        other.avatar == avatar &&
        other.email == email &&
        other.password == password &&
        other.taxId == taxId &&
        other.nomeLoja == nomeLoja;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        role.hashCode ^
        avatar.hashCode ^
        email.hashCode ^
        password.hashCode ^
        taxId.hashCode ^
        nomeLoja.hashCode;
  }
}
