import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class UsuarioModel {
  final int? id;
  final String? nome;
  final String? email;
  final String? foto;
  final String? endereco;
  final String? telefone;
  final String? coordenadas;
  final String? senha;
  final bool? whatsapp;
  final String? rool;
  UsuarioModel({
    this.id,
    this.nome,
    this.email,
    this.foto,
    this.endereco,
    this.telefone,
    this.coordenadas,
    this.senha,
    this.whatsapp,
    this.rool,
  });

  UsuarioModel copyWith({
    int? id,
    String? nome,
    String? email,
    String? foto,
    String? endereco,
    String? telefone,
    String? coordenadas,
    String? senha,
    bool? whatsapp,
    String? rool,
  }) {
    return UsuarioModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      email: email ?? this.email,
      foto: foto ?? this.foto,
      endereco: endereco ?? this.endereco,
      telefone: telefone ?? this.telefone,
      coordenadas: coordenadas ?? this.coordenadas,
      senha: senha ?? this.senha,
      whatsapp: whatsapp ?? this.whatsapp,
      rool: rool ?? this.rool,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'email': email,
      'foto': foto,
      'endereco': endereco,
      'telefone': telefone,
      'coordenadas': coordenadas,
      'senha': senha,
      'whatsapp': whatsapp,
      'rool': rool,
    };
  }

  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      email: map['email'] ?? "",
      foto: map['foto'] ?? "",
      endereco: map['endereco'] ?? "",
      telefone: map['telefone'] ?? "",
      coordenadas: map['coordenadas'] ?? "",
      senha: map['senha'] ?? "",
      whatsapp: map['whatsapp'] ?? false,
      rool: map['rool'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioModel.fromJson(String source) =>
      UsuarioModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UsuarioModel(id: $id, nome: $nome, email: $email, foto: $foto, endereco: $endereco, telefone: $telefone, coordenadas: $coordenadas, senha: $senha, whatsapp: $whatsapp, rool: $rool)';
  }

  @override
  bool operator ==(covariant UsuarioModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nome == nome &&
        other.email == email &&
        other.foto == foto &&
        other.endereco == endereco &&
        other.telefone == telefone &&
        other.coordenadas == coordenadas &&
        other.senha == senha &&
        other.whatsapp == whatsapp &&
        other.rool == rool;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        nome.hashCode ^
        email.hashCode ^
        foto.hashCode ^
        endereco.hashCode ^
        telefone.hashCode ^
        coordenadas.hashCode ^
        senha.hashCode ^
        whatsapp.hashCode ^
        rool.hashCode;
  }
}
