// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ClientPedidosResponse {
  int? idPedido;
  String? status;
  String? categoria;
  String? titulo;
  DateTime? data;
  String? prestador;
  ClientPedidosResponse({
    this.idPedido,
    this.status,
    this.categoria,
    this.titulo,
    this.data,
    this.prestador,
  });

  ClientPedidosResponse copyWith({
    int? idPedido,
    String? status,
    String? categoria,
    String? titulo,
    DateTime? data,
    String? prestador,
  }) {
    return ClientPedidosResponse(
      idPedido: idPedido ?? this.idPedido,
      status: status ?? this.status,
      categoria: categoria ?? this.categoria,
      titulo: titulo ?? this.titulo,
      data: data ?? this.data,
      prestador: prestador ?? this.prestador,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idPedido': idPedido,
      'status': status,
      'categoria': categoria,
      'titulo': titulo,
      'data': data != null
          ? "${data!.year.toString().padLeft(4, '0')}-"
                "${data?.month.toString().padLeft(2, '0')}-"
                "${data?.day.toString().padLeft(2, '0')}"
          : null,

      'prestador': prestador,
    };
  }

  factory ClientPedidosResponse.fromMap(Map<String, dynamic> map) {
    return ClientPedidosResponse(
      idPedido: map['idPedido'] ?? 0,
      status: map['status'] ?? "",
      categoria: map['categoria'] ?? "",
      titulo: map['titulo'] ?? "",
      data: map['data'] != null ? DateTime.parse(map['data']) : null,

      prestador: map['prestador'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory ClientPedidosResponse.fromJson(String source) =>
      ClientPedidosResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'ClientPedidosResponse(idPedido: $idPedido, status: $status, categoria: $categoria, titulo: $titulo, data: $data, prestador: $prestador)';
  }

  @override
  bool operator ==(covariant ClientPedidosResponse other) {
    if (identical(this, other)) return true;

    return other.idPedido == idPedido &&
        other.status == status &&
        other.categoria == categoria &&
        other.titulo == titulo &&
        other.data == data &&
        other.prestador == prestador;
  }

  @override
  int get hashCode {
    return idPedido.hashCode ^
        status.hashCode ^
        categoria.hashCode ^
        titulo.hashCode ^
        data.hashCode ^
        prestador.hashCode;
  }
}
