// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmPromocaoRequest {
  int? produto;
  double? preco;
  bool? ativa;
  AdmPromocaoRequest({this.produto, this.preco, this.ativa});

  AdmPromocaoRequest copyWith({int? produto, double? preco, bool? ativa}) {
    return AdmPromocaoRequest(
      produto: produto ?? this.produto,
      preco: preco ?? this.preco,
      ativa: ativa ?? this.ativa,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'produto': produto,
      'preco': preco,
      'ativa': ativa,
    };
  }

  factory AdmPromocaoRequest.fromMap(Map<String, dynamic> map) {
    return AdmPromocaoRequest(
      produto: map['produto'] ?? 0,
      preco: map['preco'] ?? 0.0,
      ativa: map['ativa'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmPromocaoRequest.fromJson(String source) =>
      AdmPromocaoRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'AdmPromocaoRequest(produto: $produto, preco: $preco, ativa: $ativa)';

  @override
  bool operator ==(covariant AdmPromocaoRequest other) {
    if (identical(this, other)) return true;

    return other.produto == produto &&
        other.preco == preco &&
        other.ativa == ativa;
  }

  @override
  int get hashCode => produto.hashCode ^ preco.hashCode ^ ativa.hashCode;
}
