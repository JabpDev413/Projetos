// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmProdutoRequest {
  int? id;
  String? foto;
  String? nome;
  String? descricao;
  double? preco;
  double? tamanho;
  String? um;
  int? categoria;
  bool? promocao;
  double? precoPromocional;
  bool? ativo;
  AdmProdutoRequest({
    required this.id,
    this.foto,
    this.nome,
    this.descricao,
    this.preco,
    this.tamanho,
    this.um,
    this.categoria,
    this.promocao,
    this.precoPromocional,
    this.ativo,
  });

  AdmProdutoRequest copyWith({
    int? id,
    String? foto,
    String? nome,
    String? descricao,
    double? preco,
    double? tamanho,
    String? um,
    int? categoria,
    bool? promocao,
    double? precoPromocional,
    bool? ativo,
  }) {
    return AdmProdutoRequest(
      id: id ?? this.id,
      foto: foto ?? this.foto,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      preco: preco ?? this.preco,
      tamanho: tamanho ?? this.tamanho,
      um: um ?? this.um,
      categoria: categoria ?? this.categoria,
      promocao: promocao ?? this.promocao,
      precoPromocional: precoPromocional ?? this.precoPromocional,
      ativo: ativo ?? this.ativo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'foto': foto,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'tamanho': tamanho,
      'um': um,
      'categoria': categoria,
      'promocao': promocao,
      'precoPromocional': precoPromocional,
      'ativo': ativo,
    };
  }

  factory AdmProdutoRequest.fromMap(Map<String, dynamic> map) {
    return AdmProdutoRequest(
      id: map['id'] != null ? map['id'] as int : null,
      foto: map['foto'] != null ? map['foto'] as String : null,
      nome: map['nome'] != null ? map['nome'] as String : null,
      descricao: map['descricao'] != null ? map['descricao'] as String : null,
      preco: map['preco'] != null ? map['preco'] as double : null,
      tamanho: map['tamanho'] != null ? map['tamanho'] as double : null,
      um: map['um'] != null ? map['um'] as String : null,
      categoria: map['categoria'] != null ? map['categoria'] as int : null,
      promocao: map['promocao'] != null ? map['promocao'] as bool : null,
      precoPromocional: map['precoPromocional'] != null
          ? map['precoPromocional'] as double
          : null,
      ativo: map['ativo'] != null ? map['ativo'] as bool : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmProdutoRequest.fromJson(String source) =>
      AdmProdutoRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdmProdutoRequest(id: $id, foto: $foto, nome: $nome, descricao: $descricao, preco: $preco, tamanho: $tamanho, um: $um, categoria: $categoria, promocao: $promocao, precoPromocional: $precoPromocional, ativo: $ativo)';
  }

  @override
  bool operator ==(covariant AdmProdutoRequest other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.foto == foto &&
        other.nome == nome &&
        other.descricao == descricao &&
        other.preco == preco &&
        other.tamanho == tamanho &&
        other.um == um &&
        other.categoria == categoria &&
        other.promocao == promocao &&
        other.precoPromocional == precoPromocional &&
        other.ativo == ativo;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        foto.hashCode ^
        nome.hashCode ^
        descricao.hashCode ^
        preco.hashCode ^
        tamanho.hashCode ^
        um.hashCode ^
        categoria.hashCode ^
        promocao.hashCode ^
        precoPromocional.hashCode ^
        ativo.hashCode;
  }
}
