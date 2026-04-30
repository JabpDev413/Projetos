// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SellerRecentOrderResponse {
  final String orderNumber;
  final String status;
  final String customerName;
  final double value;
  SellerRecentOrderResponse({
    required this.orderNumber,
    required this.status,
    required this.customerName,
    required this.value,
  });

  SellerRecentOrderResponse copyWith({
    String? orderNumber,
    String? status,
    String? customerName,
    double? value,
  }) {
    return SellerRecentOrderResponse(
      orderNumber: orderNumber ?? this.orderNumber,
      status: status ?? this.status,
      customerName: customerName ?? this.customerName,
      value: value ?? this.value,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orderNumber': orderNumber,
      'status': status,
      'customerName': customerName,
      'value': value,
    };
  }

  factory SellerRecentOrderResponse.fromMap(Map<String, dynamic> map) {
    return SellerRecentOrderResponse(
      orderNumber: map['orderNumber'] ?? "",
      status: map['status'] ?? "",
      customerName: map['customerName'] ?? "",
      value: map['value'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory SellerRecentOrderResponse.fromJson(String source) =>
      SellerRecentOrderResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'SellerRecentOrderResponse(orderNumber: $orderNumber, status: $status, customerName: $customerName, value: $value)';
  }

  @override
  bool operator ==(covariant SellerRecentOrderResponse other) {
    if (identical(this, other)) return true;

    return other.orderNumber == orderNumber &&
        other.status == status &&
        other.customerName == customerName &&
        other.value == value;
  }

  @override
  int get hashCode {
    return orderNumber.hashCode ^
        status.hashCode ^
        customerName.hashCode ^
        value.hashCode;
  }
}
