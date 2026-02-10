// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ResponseCardapioProduto {
  int? idCardapio;
  int? idModalidade;
  String? nome;
  num? preco;
  String? foto;
  String? descricao;
  bool? ativo;
  ResponseCardapioProduto({
    this.idCardapio,
    this.idModalidade,
    this.nome,
    this.preco,
    this.foto,
    this.descricao,
    this.ativo,
  });

  ResponseCardapioProduto copyWith({
    int? idCardapio,
    int? idModalidade,
    String? nome,
    num? preco,
    String? foto,
    String? descricao,
    bool? ativo,
  }) {
    return ResponseCardapioProduto(
      idCardapio: idCardapio ?? this.idCardapio,
      idModalidade: idModalidade ?? this.idModalidade,
      nome: nome ?? this.nome,
      preco: preco ?? this.preco,
      foto: foto ?? this.foto,
      descricao: descricao ?? this.descricao,
      ativo: ativo ?? this.ativo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idCardapio': idCardapio,
      'idModalidade': idModalidade,
      'nome': nome,
      'preco': preco,
      'foto': foto,
      'descricao': descricao,
      'ativo': ativo,
    };
  }

  factory ResponseCardapioProduto.fromMap(Map<String, dynamic> map) {
    return ResponseCardapioProduto(
      idCardapio: map['idCardapio'] ?? 0,
      idModalidade: map['idModalidade'] ?? 0,
      nome: map['nome'] ?? "",
      preco: map['preco'] ?? 0.0,
      foto: map['foto'] ?? "",
      descricao: map['descricao'] ?? "",
      ativo: map['ativo'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory ResponseCardapioProduto.fromJson(String source) =>
      ResponseCardapioProduto.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'ResponseCardapioProduto(idCardapio: $idCardapio, idModalidade: $idModalidade, nome: $nome, preco: $preco, foto: $foto, descricao: $descricao, ativo: $ativo)';
  }

  @override
  bool operator ==(covariant ResponseCardapioProduto other) {
    if (identical(this, other)) return true;

    return other.idCardapio == idCardapio &&
        other.idModalidade == idModalidade &&
        other.nome == nome &&
        other.preco == preco &&
        other.foto == foto &&
        other.descricao == descricao &&
        other.ativo == ativo;
  }

  @override
  int get hashCode {
    return idCardapio.hashCode ^
        idModalidade.hashCode ^
        nome.hashCode ^
        preco.hashCode ^
        foto.hashCode ^
        descricao.hashCode ^
        ativo.hashCode;
  }
}
