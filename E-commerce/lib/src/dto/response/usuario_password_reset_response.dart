// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UsuarioPasswordResetResponse {
  final String email;
  final int code;
  UsuarioPasswordResetResponse({required this.email, required this.code});

  UsuarioPasswordResetResponse copyWith({String? email, int? code}) {
    return UsuarioPasswordResetResponse(
      email: email ?? this.email,
      code: code ?? this.code,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': email, 'code': code};
  }

  factory UsuarioPasswordResetResponse.fromMap(Map<String, dynamic> map) {
    return UsuarioPasswordResetResponse(
      email: map['email'] ?? "",
      code: map['code'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioPasswordResetResponse.fromJson(String source) =>
      UsuarioPasswordResetResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'UsuarioPasswordResetResponse(email: $email, code: $code)';

  @override
  bool operator ==(covariant UsuarioPasswordResetResponse other) {
    if (identical(this, other)) return true;

    return other.email == email && other.code == code;
  }

  @override
  int get hashCode => email.hashCode ^ code.hashCode;
}
