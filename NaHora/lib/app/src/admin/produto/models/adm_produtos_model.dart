// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmProdutosModel {
  int? id;
  String? nome;
  String? descricao;
  String? categoria;
  double? preco;
  double? precoPromocao;
  String? um;
  double? quantidade;
  bool? ativo;
  bool? promocao;
  AdmProdutosModel({
    this.id,
    this.nome,
    this.descricao,
    this.categoria,
    this.preco,
    this.precoPromocao,
    this.um,
    this.quantidade,
    this.ativo,
    this.promocao,
  });

  AdmProdutosModel copyWith({
    int? id,
    String? nome,
    String? descricao,
    String? categoria,
    double? preco,
    double? precoPromocao,
    String? um,
    double? quantidade,
    bool? ativo,
    bool? promocao,
  }) {
    return AdmProdutosModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      categoria: categoria ?? this.categoria,
      preco: preco ?? this.preco,
      precoPromocao: precoPromocao ?? this.precoPromocao,
      um: um ?? this.um,
      quantidade: quantidade ?? this.quantidade,
      ativo: ativo ?? this.ativo,
      promocao: promocao ?? this.promocao,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'categoria': categoria,
      'preco': preco,
      'precoPromocao': precoPromocao,
      'um': um,
      'quantidade': quantidade,
      'ativo': ativo,
      'promocao': promocao,
    };
  }

  factory AdmProdutosModel.fromMap(Map<String, dynamic> map) {
    return AdmProdutosModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
      categoria: map['categoria'] ?? "",
      preco: map['preco'] ?? 0.0,
      precoPromocao: map['precoPromocao'] ?? 0.0,
      um: map['um'] ?? "",
      quantidade: map['quantidade'] ?? 0.0,
      ativo: map['ativo'] ?? false,
      promocao: map['promocao'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmProdutosModel.fromJson(String source) =>
      AdmProdutosModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdmProdutosModel(id: $id, nome: $nome, descricao: $descricao, categoria: $categoria, preco: $preco, precoPromocao: $precoPromocao, um: $um, quantidade: $quantidade, ativo: $ativo, promocao: $promocao)';
  }

  @override
  bool operator ==(covariant AdmProdutosModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nome == nome &&
        other.descricao == descricao &&
        other.categoria == categoria &&
        other.preco == preco &&
        other.precoPromocao == precoPromocao &&
        other.um == um &&
        other.quantidade == quantidade &&
        other.ativo == ativo &&
        other.promocao == promocao;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        nome.hashCode ^
        descricao.hashCode ^
        categoria.hashCode ^
        preco.hashCode ^
        precoPromocao.hashCode ^
        um.hashCode ^
        quantidade.hashCode ^
        ativo.hashCode ^
        promocao.hashCode;
  }
}
