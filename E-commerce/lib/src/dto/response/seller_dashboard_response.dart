// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:ecommerce/src/dto/response/seller_recent_order_response.dart';
import 'package:ecommerce/src/dto/response/seller_sales_data_response.dart';

class SellerDashboardResponse {
  final double totalVendas;
  final int ordensAtivas;
  final int stockCount;
  final double avaliacao;
  final List<SellerSalesDataResponse> salesDataDto;
  final List<SellerRecentOrderResponse> recentOrderDto;
  SellerDashboardResponse({
    required this.totalVendas,
    required this.ordensAtivas,
    required this.stockCount,
    required this.avaliacao,
    required this.salesDataDto,
    required this.recentOrderDto,
  });

  SellerDashboardResponse copyWith({
    double? totalVendas,
    int? ordensAtivas,
    int? stockCount,
    double? avaliacao,
    List<SellerSalesDataResponse>? salesDataDto,
    List<SellerRecentOrderResponse>? recentOrderDto,
  }) {
    return SellerDashboardResponse(
      totalVendas: totalVendas ?? this.totalVendas,
      ordensAtivas: ordensAtivas ?? this.ordensAtivas,
      stockCount: stockCount ?? this.stockCount,
      avaliacao: avaliacao ?? this.avaliacao,
      salesDataDto: salesDataDto ?? this.salesDataDto,
      recentOrderDto: recentOrderDto ?? this.recentOrderDto,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'totalVendas': totalVendas,
      'ordensAtivas': ordensAtivas,
      'stockCount': stockCount,
      'avaliacao': avaliacao,
      // Garante que a lista de DTOs seja convertida em uma lista de Maps
      'salesDataDto': salesDataDto.map((x) => x.toMap()).toList(),
      'recentOrderDto': recentOrderDto.map((x) => x.toMap()).toList(),
    };
  }

  factory SellerDashboardResponse.fromMap(Map<String, dynamic> map) {
    return SellerDashboardResponse(
      // .toDouble() evita erro caso o JSON venha como 10 em vez de 10.0
      totalVendas: (map['totalVendas'] ?? 0.0).toDouble(),
      ordensAtivas: map['ordensAtivas'] as int? ?? 0,
      stockCount: map['stockCount'] as int? ?? 0,
      avaliacao: (map['avaliacao'] ?? 0.0).toDouble(),

      // Ajustado para mapear de List<dynamic> para a sua classe de resposta
      salesDataDto: map['salesDataDto'] != null
          ? List<SellerSalesDataResponse>.from(
              (map['salesDataDto'] as List).map(
                (x) => SellerSalesDataResponse.fromMap(x),
              ),
            )
          : [],

      recentOrderDto: map['recentOrderDto'] != null
          ? List<SellerRecentOrderResponse>.from(
              (map['recentOrderDto'] as List).map(
                (x) => SellerRecentOrderResponse.fromMap(x),
              ),
            )
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory SellerDashboardResponse.fromJson(String source) =>
      SellerDashboardResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'SellerDashboardResponse(totalVendas: $totalVendas, ordensAtivas: $ordensAtivas, stockCount: $stockCount, avaliacao: $avaliacao, salesDataDto: $salesDataDto, recentOrderDto: $recentOrderDto)';
  }

  @override
  bool operator ==(covariant SellerDashboardResponse other) {
    if (identical(this, other)) return true;

    return other.totalVendas == totalVendas &&
        other.ordensAtivas == ordensAtivas &&
        other.stockCount == stockCount &&
        other.avaliacao == avaliacao &&
        listEquals(other.salesDataDto, salesDataDto) &&
        listEquals(other.recentOrderDto, recentOrderDto);
  }

  @override
  int get hashCode {
    return totalVendas.hashCode ^
        ordensAtivas.hashCode ^
        stockCount.hashCode ^
        avaliacao.hashCode ^
        salesDataDto.hashCode ^
        recentOrderDto.hashCode;
  }
}
