// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SellerSalesDataResponse {
  final String day;
  final double value;
  SellerSalesDataResponse({required this.day, required this.value});

  SellerSalesDataResponse copyWith({String? day, double? value}) {
    return SellerSalesDataResponse(
      day: day ?? this.day,
      value: value ?? this.value,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'value': value};
  }

  factory SellerSalesDataResponse.fromMap(Map<String, dynamic> map) {
    return SellerSalesDataResponse(
      day: map['day'] ?? "",
      value: map['value'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory SellerSalesDataResponse.fromJson(String source) =>
      SellerSalesDataResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() => 'SellerSalesDataResponse(day: $day, value: $value)';

  @override
  bool operator ==(covariant SellerSalesDataResponse other) {
    if (identical(this, other)) return true;

    return other.day == day && other.value == value;
  }

  @override
  int get hashCode => day.hashCode ^ value.hashCode;
}
