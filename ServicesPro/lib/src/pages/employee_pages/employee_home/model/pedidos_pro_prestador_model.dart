// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PedidosProPrestadorModel {
  int? idPedido;
  bool? prioridade;
  int? idCategoria;
  String? categoria;
  String? titulo;
  String? descricao;
  DateTime? dataPublicacao;
  String? endereco;
  String? nomeCliente;
  String? telefone;
  String? fotoCliente;
  int? idCliente;
  num? avalicao;
  PedidosProPrestadorModel({
    this.idPedido,
    this.prioridade,
    this.idCategoria,
    this.categoria,
    this.titulo,
    this.descricao,
    this.dataPublicacao,
    this.endereco,
    this.nomeCliente,
    this.telefone,
    this.fotoCliente,
    this.idCliente,
    this.avalicao,
  });

  PedidosProPrestadorModel copyWith({
    int? idPedido,
    bool? prioridade,
    int? idCategoria,
    String? categoria,
    String? titulo,
    String? descricao,
    DateTime? dataPublicacao,
    String? endereco,
    String? nomeCliente,
    String? telefone,
    String? fotoCliente,
    int? idCliente,
    num? avalicao,
  }) {
    return PedidosProPrestadorModel(
      idPedido: idPedido ?? this.idPedido,
      prioridade: prioridade ?? this.prioridade,
      idCategoria: idCategoria ?? this.idCategoria,
      categoria: categoria ?? this.categoria,
      titulo: titulo ?? this.titulo,
      descricao: descricao ?? this.descricao,
      dataPublicacao: dataPublicacao ?? this.dataPublicacao,
      endereco: endereco ?? this.endereco,
      nomeCliente: nomeCliente ?? this.nomeCliente,
      telefone: telefone ?? this.telefone,
      fotoCliente: fotoCliente ?? this.fotoCliente,
      idCliente: idCliente ?? this.idCliente,
      avalicao: avalicao ?? this.avalicao,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idPedido': idPedido,
      'prioridade': prioridade,
      'idCategoria': idCategoria,
      'categoria': categoria,
      'titulo': titulo,
      'descricao': descricao,
      'dataPublicacao': dataPublicacao != null
          ? "${dataPublicacao!.year.toString().padLeft(4, '0')}-"
                "${dataPublicacao?.month.toString().padLeft(2, '0')}-"
                "${dataPublicacao?.day.toString().padLeft(2, '0')}"
          : null,
      'endereco': endereco,
      'nomeCliente': nomeCliente,
      'telefone': telefone,
      'fotoCliente': fotoCliente,
      'idCliente': idCliente,
      'avalicao': avalicao,
    };
  }

  factory PedidosProPrestadorModel.fromMap(Map<String, dynamic> map) {
    return PedidosProPrestadorModel(
      idPedido: map['idPedido'] != null ? map['idPedido'] as int : null,
      prioridade: map['prioridade'] != null ? map['prioridade'] as bool : null,
      idCategoria: map['idCategoria'] != null
          ? map['idCategoria'] as int
          : null,
      categoria: map['categoria'] != null ? map['categoria'] as String : null,
      titulo: map['titulo'] != null ? map['titulo'] as String : null,
      descricao: map['descricao'] != null ? map['descricao'] as String : null,
      dataPublicacao: map['dataPublicacao'] != null
          ? DateTime.parse(map['dataPublicacao'])
          : null,
      endereco: map['endereco'] != null ? map['endereco'] as String : null,
      nomeCliente: map['nomeCliente'] != null
          ? map['nomeCliente'] as String
          : null,
      telefone: map['telefone'] ?? "",
      fotoCliente: map['fotoCliente'] ?? "",
      idCliente: map['idCliente'] ?? 0,
      avalicao: map['avalicao'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory PedidosProPrestadorModel.fromJson(String source) =>
      PedidosProPrestadorModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'PedidosProPrestadorModel(idPedido: $idPedido, prioridade: $prioridade, idCategoria: $idCategoria, categoria: $categoria, titulo: $titulo, descricao: $descricao, dataPublicacao: $dataPublicacao, endereco: $endereco, nomeCliente: $nomeCliente, telefone: $telefone, fotoCliente: $fotoCliente,idCliente: $idCliente, avalicao: $avalicao)';
  }

  @override
  bool operator ==(covariant PedidosProPrestadorModel other) {
    if (identical(this, other)) return true;

    return other.idPedido == idPedido &&
        other.prioridade == prioridade &&
        other.idCategoria == idCategoria &&
        other.categoria == categoria &&
        other.titulo == titulo &&
        other.descricao == descricao &&
        other.dataPublicacao == dataPublicacao &&
        other.endereco == endereco &&
        other.nomeCliente == nomeCliente &&
        other.telefone == telefone &&
        other.fotoCliente == fotoCliente &&
        other.idCliente == idCliente &&
        other.avalicao == avalicao;
  }

  @override
  int get hashCode {
    return idPedido.hashCode ^
        prioridade.hashCode ^
        idCategoria.hashCode ^
        categoria.hashCode ^
        titulo.hashCode ^
        descricao.hashCode ^
        dataPublicacao.hashCode ^
        endereco.hashCode ^
        nomeCliente.hashCode ^
        telefone.hashCode ^
        fotoCliente.hashCode ^
        idCliente.hashCode ^
        avalicao.hashCode;
  }
}
