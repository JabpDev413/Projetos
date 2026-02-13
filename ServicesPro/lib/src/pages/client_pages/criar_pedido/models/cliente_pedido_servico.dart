// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ClientePedidoServico {
  int? idCategoria;
  String? titulo;
  String? descricao;
  String? endereco;
  ClientePedidoServico({
    this.idCategoria,
    this.titulo,
    this.descricao,
    this.endereco,
  });

  ClientePedidoServico copyWith({
    int? idCategoria,
    String? titulo,
    String? descricao,
    String? endereco,
  }) {
    return ClientePedidoServico(
      idCategoria: idCategoria ?? this.idCategoria,
      titulo: titulo ?? this.titulo,
      descricao: descricao ?? this.descricao,
      endereco: endereco ?? this.endereco,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idCategoria': idCategoria,
      'titulo': titulo,
      'descricao': descricao,
      'endereco': endereco,
    };
  }

  factory ClientePedidoServico.fromMap(Map<String, dynamic> map) {
    return ClientePedidoServico(
      idCategoria: map['idCategoria'] ?? 0,
      titulo: map['titulo'] ?? "",
      descricao: map['descricao'] ?? "",
      endereco: map['endereco'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory ClientePedidoServico.fromJson(String source) =>
      ClientePedidoServico.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ClientePedidoServico(idCategoria: $idCategoria, titulo: $titulo, descricao: $descricao, endereco: $endereco)';
  }

  @override
  bool operator ==(covariant ClientePedidoServico other) {
    if (identical(this, other)) return true;

    return other.idCategoria == idCategoria &&
        other.titulo == titulo &&
        other.descricao == descricao &&
        other.endereco == endereco;
  }

  @override
  int get hashCode {
    return idCategoria.hashCode ^
        titulo.hashCode ^
        descricao.hashCode ^
        endereco.hashCode;
  }
}
