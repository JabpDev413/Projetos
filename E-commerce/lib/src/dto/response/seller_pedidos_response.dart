// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:ecommerce/src/dto/response/seller_order_item_response.dart';

class SellerPedidosResponse {
  final int id;
  final String orderNumber;
  final String data;
  final double valueTotal;
  final String status;
  final String paymentMethod;
  final String customerName;
  final String customerAddress;
  final List<SellerOrderItemResponse> orderItens;
  SellerPedidosResponse({
    required this.id,
    required this.orderNumber,
    required this.data,
    required this.valueTotal,
    required this.status,
    required this.paymentMethod,
    required this.customerName,
    required this.customerAddress,
    required this.orderItens,
  });

  SellerPedidosResponse copyWith({
    int? id,
    String? orderNumber,
    String? data,
    double? valueTotal,
    String? status,
    String? paymentMethod,
    String? customerName,
    String? customerAddress,
    List<SellerOrderItemResponse>? orderItens,
  }) {
    return SellerPedidosResponse(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      data: data ?? this.data,
      valueTotal: valueTotal ?? this.valueTotal,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      customerName: customerName ?? this.customerName,
      customerAddress: customerAddress ?? this.customerAddress,
      orderItens: orderItens ?? this.orderItens,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'orderNumber': orderNumber,
      'data': data,
      'valueTotal': valueTotal,
      'status': status,
      'paymentMethod': paymentMethod,
      'customerName': customerName,
      'customerAddress': customerAddress,
      'orderItens': orderItens.map((x) => x.toMap()).toList(),
    };
  }

  factory SellerPedidosResponse.fromMap(Map<String, dynamic> map) {
    return SellerPedidosResponse(
      id: map['id'] ?? 0,
      orderNumber: map['orderNumber'] ?? "",
      data: map['data'] ?? "",
      valueTotal: map['valueTotal'] ?? 0.0,
      status: map['status'] ?? "",
      paymentMethod: map['paymentMethod'] ?? "",
      customerName: map['customerName'] ?? "",
      customerAddress: map['customerAddress'] ?? "",
      orderItens: map['orderItens'] != null
          ? List<SellerOrderItemResponse>.from(
              (map['orderItens'] as List).map(
                // Use a chave correta aqui
                (x) => SellerOrderItemResponse.fromMap(x),
              ),
            )
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory SellerPedidosResponse.fromJson(String source) =>
      SellerPedidosResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'SellerPedidosResponse(id: $id, orderNumber: $orderNumber, data: $data, valueTotal: $valueTotal, status: $status, paymentMethod: $paymentMethod, customerName: $customerName, customerAddress: $customerAddress, orderItens: $orderItens)';
  }

  @override
  bool operator ==(covariant SellerPedidosResponse other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.orderNumber == orderNumber &&
        other.data == data &&
        other.valueTotal == valueTotal &&
        other.status == status &&
        other.paymentMethod == paymentMethod &&
        other.customerName == customerName &&
        other.customerAddress == customerAddress &&
        listEquals(other.orderItens, orderItens);
  }

  @override
  int get hashCode {
    return id.hashCode ^
        orderNumber.hashCode ^
        data.hashCode ^
        valueTotal.hashCode ^
        status.hashCode ^
        paymentMethod.hashCode ^
        customerName.hashCode ^
        customerAddress.hashCode ^
        orderItens.hashCode;
  }
}
