// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class EmployeePedidosModel {
  int? idPedido;
  String? status;
  String? categoria;
  String? titulo;
  DateTime? data;
  String? cliente;
  int? idCliente;
  EmployeePedidosModel({
    this.idPedido,
    this.status,
    this.categoria,
    this.titulo,
    this.data,
    this.cliente,
    this.idCliente,
  });

  EmployeePedidosModel copyWith({
    int? idPedido,
    String? status,
    String? categoria,
    String? titulo,
    DateTime? data,
    String? cliente,
    int? idCliente,
  }) {
    return EmployeePedidosModel(
      idPedido: idPedido ?? this.idPedido,
      status: status ?? this.status,
      categoria: categoria ?? this.categoria,
      titulo: titulo ?? this.titulo,
      data: data ?? this.data,
      cliente: cliente ?? this.cliente,
      idCliente: idCliente ?? this.idCliente,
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
      'cliente': cliente,
      'idCliente': idCliente,
    };
  }

  factory EmployeePedidosModel.fromMap(Map<String, dynamic> map) {
    return EmployeePedidosModel(
      idPedido: map['idPedido'] != null ? map['idPedido'] as int : null,
      status: map['status'] != null ? map['status'] as String : null,
      categoria: map['categoria'] != null ? map['categoria'] as String : null,
      titulo: map['titulo'] != null ? map['titulo'] as String : null,
      data: map['data'] != null ? DateTime.parse(map['data']) : null,
      cliente: map['cliente'] != null ? map['cliente'] as String : null,
      idCliente: map['idCliente'] != null ? map['idCliente'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory EmployeePedidosModel.fromJson(String source) =>
      EmployeePedidosModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'EmployeePedidosModel(idPedido: $idPedido, status: $status, categoria: $categoria, titulo: $titulo, data: $data, cliente: $cliente, idCliente: $idCliente)';
  }

  @override
  bool operator ==(covariant EmployeePedidosModel other) {
    if (identical(this, other)) return true;

    return other.idPedido == idPedido &&
        other.status == status &&
        other.categoria == categoria &&
        other.titulo == titulo &&
        other.data == data &&
        other.cliente == cliente &&
        other.idCliente == idCliente;
  }

  @override
  int get hashCode {
    return idPedido.hashCode ^
        status.hashCode ^
        categoria.hashCode ^
        titulo.hashCode ^
        data.hashCode ^
        cliente.hashCode ^
        idCliente.hashCode;
  }
}
