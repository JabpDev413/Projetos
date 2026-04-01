// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UsuarioLoginDtoRequest {
  final String email;
  final String password;
  UsuarioLoginDtoRequest({required this.email, required this.password});

  UsuarioLoginDtoRequest copyWith({String? email, String? password}) {
    return UsuarioLoginDtoRequest(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'password': password};
  }

  factory UsuarioLoginDtoRequest.fromMap(Map<String, dynamic> map) {
    return UsuarioLoginDtoRequest(
      email: map['email'] ?? "",
      password: map['password'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioLoginDtoRequest.fromJson(String source) =>
      UsuarioLoginDtoRequest.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'UsuarioLoginDtoRequest(email: $email, password: $password)';

  @override
  bool operator ==(covariant UsuarioLoginDtoRequest other) {
    if (identical(this, other)) return true;

    return other.email == email && other.password == password;
  }

  @override
  int get hashCode => email.hashCode ^ password.hashCode;
}
