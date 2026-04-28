// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UsuarioModel {
  final String name;
  final String role;
  final String avatar;
  final String email;
  final String password;
  final String taxId;
  final String nameStore;
  final bool ativeStore;
  final String endereco;
  final String telefone;
  UsuarioModel({
    required this.name,
    required this.role,
    required this.avatar,
    required this.email,
    required this.password,
    required this.taxId,
    required this.nameStore,
    required this.ativeStore,
    required this.endereco,
    required this.telefone,
  });

  UsuarioModel copyWith({
    String? name,
    String? role,
    String? avatar,
    String? email,
    String? password,
    String? taxId,
    String? nameStore,
    bool? ativeStore,
    String? endereco,
    String? telefone,
  }) {
    return UsuarioModel(
      name: name ?? this.name,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      email: email ?? this.email,
      password: password ?? this.password,
      taxId: taxId ?? this.taxId,
      nameStore: nameStore ?? this.nameStore,
      ativeStore: ativeStore ?? this.ativeStore,
      endereco: endereco ?? this.endereco,
      telefone: telefone ?? this.telefone,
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
      'nameStore': nameStore,
      'ativeStore': ativeStore,
      'endereco': endereco,
      'telefone': telefone,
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
      nameStore: map['nameStore'] ?? "",
      ativeStore: map['ativeStore'] ?? false,
      endereco: map['endereco'] ?? "",
      telefone: map['telefone'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioModel.fromJson(String source) =>
      UsuarioModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UsuarioModel(name: $name, role: $role, avatar: $avatar, email: $email, password: $password, taxId: $taxId, nameStore: $nameStore, ativeStore: $ativeStore, endereco: $endereco, telefone: $telefone)';
  }

  @override
  bool operator ==(covariant UsuarioModel other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.role == role &&
        other.avatar == avatar &&
        other.email == email &&
        other.password == password &&
        other.taxId == taxId &&
        other.nameStore == nameStore &&
        other.ativeStore == ativeStore &&
        other.endereco == endereco &&
        other.telefone == telefone;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        role.hashCode ^
        avatar.hashCode ^
        email.hashCode ^
        password.hashCode ^
        taxId.hashCode ^
        nameStore.hashCode ^
        ativeStore.hashCode ^
        endereco.hashCode ^
        telefone.hashCode;
  }
}
