// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ResponseToken {
  String? token;
  String? mesa;
  ResponseToken({this.token, this.mesa});

  ResponseToken copyWith({String? token, String? mesa}) {
    return ResponseToken(token: token ?? this.token, mesa: mesa ?? this.mesa);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': token, 'mesa': mesa};
  }

  factory ResponseToken.fromMap(Map<String, dynamic> map) {
    return ResponseToken(token: map['token'] ?? "", mesa: map['mesa'] ?? "");
  }

  String toJson() => json.encode(toMap());

  factory ResponseToken.fromJson(String source) =>
      ResponseToken.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'ResponseToken(token: $token, mesa: $mesa)';

  @override
  bool operator ==(covariant ResponseToken other) {
    if (identical(this, other)) return true;

    return other.token == token && other.mesa == mesa;
  }

  @override
  int get hashCode => token.hashCode ^ mesa.hashCode;
}
