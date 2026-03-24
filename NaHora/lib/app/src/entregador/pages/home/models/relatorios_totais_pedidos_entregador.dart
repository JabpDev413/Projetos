// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class RelatoriosTotaisPedidosEntregador {
  int? totalAceitos;
  int? totalRecusados;
  int? totalEntregados;
  RelatoriosTotaisPedidosEntregador({
    this.totalAceitos,
    this.totalRecusados,
    this.totalEntregados,
  });

  RelatoriosTotaisPedidosEntregador copyWith({
    int? totalAceitos,
    int? totalRecusados,
    int? totalEntregados,
  }) {
    return RelatoriosTotaisPedidosEntregador(
      totalAceitos: totalAceitos ?? this.totalAceitos,
      totalRecusados: totalRecusados ?? this.totalRecusados,
      totalEntregados: totalEntregados ?? this.totalEntregados,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'totalAceitos': totalAceitos,
      'totalRecusados': totalRecusados,
      'totalEntregados': totalEntregados,
    };
  }

  factory RelatoriosTotaisPedidosEntregador.fromMap(Map<String, dynamic> map) {
    return RelatoriosTotaisPedidosEntregador(
      totalAceitos: map['totalAceitos'] ?? 0,
      totalRecusados: map['totalRecusados'] ?? 0,
      totalEntregados: map['totalEntregados'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory RelatoriosTotaisPedidosEntregador.fromJson(String source) =>
      RelatoriosTotaisPedidosEntregador.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'RelatoriosTotaisPedidosEntregador(totalAceitos: $totalAceitos, totalRecusados: $totalRecusados, totalEntregados: $totalEntregados)';

  @override
  bool operator ==(covariant RelatoriosTotaisPedidosEntregador other) {
    if (identical(this, other)) return true;

    return other.totalAceitos == totalAceitos &&
        other.totalRecusados == totalRecusados &&
        other.totalEntregados == totalEntregados;
  }

  @override
  int get hashCode =>
      totalAceitos.hashCode ^
      totalRecusados.hashCode ^
      totalEntregados.hashCode;
}
