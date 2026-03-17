import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProdutoModel {
  int? id;
  String? nome;
  String? descricao;
  double? preco;
  String? foto;
  ProdutoModel({this.id, this.nome, this.descricao, this.preco, this.foto});

  ProdutoModel copyWith({
    int? id,
    String? nome,
    String? descricao,
    double? preco,
    String? foto,
  }) {
    return ProdutoModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      preco: preco ?? this.preco,
      foto: foto ?? this.foto,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'foto': foto,
    };
  }

  factory ProdutoModel.fromMap(Map<String, dynamic> map) {
    return ProdutoModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
      preco: map['preco'] ?? 0.0,
      foto: map['foto'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory ProdutoModel.fromJson(String source) =>
      ProdutoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProdutoModel(id: $id, nome: $nome, descricao: $descricao, preco: $preco, foto: $foto)';
  }

  @override
  bool operator ==(covariant ProdutoModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nome == nome &&
        other.descricao == descricao &&
        other.preco == preco &&
        other.foto == foto;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        nome.hashCode ^
        descricao.hashCode ^
        preco.hashCode ^
        foto.hashCode;
  }
}
