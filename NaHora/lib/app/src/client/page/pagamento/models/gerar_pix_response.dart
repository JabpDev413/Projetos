// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class GerarPixResponse {
  String? qrCodeBase64;
  String? qrCode;
  int? paymentId;
  GerarPixResponse({this.qrCodeBase64, this.qrCode, this.paymentId});

  GerarPixResponse copyWith({
    String? qrCodeBase64,
    String? qrCode,
    int? paymentId,
  }) {
    return GerarPixResponse(
      qrCodeBase64: qrCodeBase64 ?? this.qrCodeBase64,
      qrCode: qrCode ?? this.qrCode,
      paymentId: paymentId ?? this.paymentId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'qrCodeBase64': qrCodeBase64,
      'qrCode': qrCode,
      'paymentId': paymentId,
    };
  }

  factory GerarPixResponse.fromMap(Map<String, dynamic> map) {
    return GerarPixResponse(
      qrCodeBase64: map['qrCodeBase64'] ?? "",
      qrCode: map['qrCode'] ?? "",
      paymentId: map['paymentId'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory GerarPixResponse.fromJson(String source) =>
      GerarPixResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'GerarPixResponse(qrCodeBase64: $qrCodeBase64, qrCode: $qrCode, paymentId: $paymentId)';

  @override
  bool operator ==(covariant GerarPixResponse other) {
    if (identical(this, other)) return true;

    return other.qrCodeBase64 == qrCodeBase64 &&
        other.qrCode == qrCode &&
        other.paymentId == paymentId;
  }

  @override
  int get hashCode =>
      qrCodeBase64.hashCode ^ qrCode.hashCode ^ paymentId.hashCode;
}
