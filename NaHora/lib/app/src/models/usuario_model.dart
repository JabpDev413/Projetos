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
    };
  }

  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      id: map['id'] != null ? map['id'] as int : null,
      nome: map['nome'] != null ? map['nome'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      foto: map['foto'] != null ? map['foto'] as String : null,
      endereco: map['endereco'] != null ? map['endereco'] as String : null,
      telefone: map['telefone'] != null ? map['telefone'] as String : null,
      coordenadas: map['coordenadas'] != null
          ? map['coordenadas'] as String
          : null,
      senha: map['senha'] != null ? map['senha'] as String : null,
      whatsapp: map['whatsapp'] != null ? map['whatsapp'] as bool : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UsuarioModel.fromJson(String source) =>
      UsuarioModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UsuarioModel(id: $id, nome: $nome, email: $email, foto: $foto, endereco: $endereco, telefone: $telefone, coordenadas: $coordenadas, senha: $senha, whatsapp: $whatsapp)';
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
        other.whatsapp == whatsapp;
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
        whatsapp.hashCode;
  }
}
