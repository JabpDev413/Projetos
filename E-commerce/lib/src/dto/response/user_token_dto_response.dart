// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:ecommerce/src/enuns/role_enum.dart';

class UserTokenDtoResponse {
  final String name;
  final RoleEnum role;
  final String avatar;
  final String email;
  final String taxId;
  final String token;
  final String nameStore;
  final bool ativeStore;
  final String endereco;
  final String telefone;
  final bool alertEmail;
  final bool alertPushNotification;

  UserTokenDtoResponse({
    required this.name,
    required this.role,
    required this.avatar,
    required this.email,
    required this.taxId,
    required this.token,
    required this.nameStore,
    required this.ativeStore,
    required this.endereco,
    required this.telefone,
    required this.alertEmail,
    required this.alertPushNotification,
  });

  UserTokenDtoResponse copyWith({
    String? name,
    RoleEnum? role,
    String? avatar,
    String? email,
    String? taxId,
    String? token,
    String? nameStore,
    bool? ativeStore,
    String? endereco,
    String? telefone,
    bool? alertEmail,
    bool? alertPushNotification,
  }) {
    return UserTokenDtoResponse(
      name: name ?? this.name,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
      email: email ?? this.email,
      taxId: taxId ?? this.taxId,
      token: token ?? this.token,
      nameStore: nameStore ?? this.nameStore,
      ativeStore: ativeStore ?? this.ativeStore,
      endereco: endereco ?? this.endereco,
      telefone: telefone ?? this.telefone,
      alertEmail: alertEmail ?? this.alertEmail,
      alertPushNotification:
          alertPushNotification ?? this.alertPushNotification,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'role': role.name,
      'avatar': avatar,
      'email': email,
      'taxId': taxId,
      'token': token,
      'nameStore': nameStore,
      'ativeStore': ativeStore,
      'endereco': endereco,
      'telefone': telefone,
      'alertEmail': alertEmail,
      'alertPushNotification': alertPushNotification,
    };
  }

  factory UserTokenDtoResponse.fromMap(Map<String, dynamic> map) {
    return UserTokenDtoResponse(
      name: map['name'] ?? "",
      role: map['role'] == 'CUSTOMER' ? RoleEnum.CUSTOMER : RoleEnum.SELLER,
      avatar: map['avatar'] ?? "",
      email: map['email'] ?? "",
      taxId: map['taxId'] ?? "",
      token: map['token'] ?? "",
      nameStore: map['nameStore'] ?? "",
      ativeStore: map['ativeStore'] ?? true,
      endereco: map['endereco'] ?? "",
      telefone: map['telefone'] ?? "",
      alertEmail: map['alertEmail'],
      alertPushNotification: map['alertPushNotification'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserTokenDtoResponse.fromJson(String source) =>
      UserTokenDtoResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserTokenDtoResponse(name: $name, role: $role, avatar: $avatar, email: $email, taxId: $taxId, token: $token, nameStore: $nameStore, ativeStore: $ativeStore, endereco: $endereco, telefone: $telefone, alertEmail: $alertEmail, alertPushNotification: $alertPushNotification)';
  }

  @override
  bool operator ==(covariant UserTokenDtoResponse other) {
    if (identical(this, other)) return true;

    return other.name == name &&
        other.role == role &&
        other.avatar == avatar &&
        other.email == email &&
        other.taxId == taxId &&
        other.token == token &&
        other.nameStore == nameStore &&
        other.ativeStore == ativeStore &&
        other.endereco == endereco &&
        other.telefone == telefone &&
        other.alertEmail == alertEmail &&
        other.alertPushNotification == alertPushNotification;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        role.hashCode ^
        avatar.hashCode ^
        email.hashCode ^
        taxId.hashCode ^
        token.hashCode ^
        nameStore.hashCode ^
        ativeStore.hashCode ^
        endereco.hashCode ^
        telefone.hashCode ^
        alertEmail.hashCode ^
        alertPushNotification.hashCode;
  }
}
