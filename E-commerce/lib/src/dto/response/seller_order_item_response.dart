// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SellerOrderItemResponse {
  final int itemId;
  final String productName;
  final String productDescription;
  final String productPrice;
  final String tamanho;
  final String image;
  final String category;
  SellerOrderItemResponse({
    required this.itemId,
    required this.productName,
    required this.productDescription,
    required this.productPrice,
    required this.tamanho,
    required this.image,
    required this.category,
  });

  SellerOrderItemResponse copyWith({
    int? itemId,
    String? productName,
    String? productDescription,
    String? productPrice,
    String? tamanho,
    String? image,
    String? category,
  }) {
    return SellerOrderItemResponse(
      itemId: itemId ?? this.itemId,
      productName: productName ?? this.productName,
      productDescription: productDescription ?? this.productDescription,
      productPrice: productPrice ?? this.productPrice,
      tamanho: tamanho ?? this.tamanho,
      image: image ?? this.image,
      category: category ?? this.category,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'itemId': itemId,
      'productName': productName,
      'productDescription': productDescription,
      'productPrice': productPrice,
      'tamanho': tamanho,
      'image': image,
      'category': category,
    };
  }

  factory SellerOrderItemResponse.fromMap(Map<String, dynamic> map) {
    return SellerOrderItemResponse(
      itemId: map['itemid'] ?? map['itemId'] ?? 0,
      productName: map['productname'] ?? map['productName'] ?? "",
      productDescription:
          map['productdescription'] ?? map['productDescription'] ?? "",
      productPrice:
          map['productprice']?.toString() ??
          map['productPrice']?.toString() ??
          "",
      tamanho: map['tamanho'] ?? "",
      image: map['image'] ?? "",
      category: map['category'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory SellerOrderItemResponse.fromJson(String source) =>
      SellerOrderItemResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'SellerOrderItemResponse(itemId: $itemId, productName: $productName, productDescription: $productDescription, productPrice: $productPrice, tamanho: $tamanho, image: $image, category: $category)';
  }

  @override
  bool operator ==(covariant SellerOrderItemResponse other) {
    if (identical(this, other)) return true;

    return other.itemId == itemId &&
        other.productName == productName &&
        other.productDescription == productDescription &&
        other.productPrice == productPrice &&
        other.tamanho == tamanho &&
        other.image == image &&
        other.category == category;
  }

  @override
  int get hashCode {
    return itemId.hashCode ^
        productName.hashCode ^
        productDescription.hashCode ^
        productPrice.hashCode ^
        tamanho.hashCode ^
        image.hashCode ^
        category.hashCode;
  }
}
