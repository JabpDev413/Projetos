class PromocoesModel {
  final int id;
  final String nome;
  final String descricao;
  final double precoOriginal;
  final double precoPromocional;
  final String foto;

  PromocoesModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.precoOriginal,
    required this.precoPromocional,
    required this.foto,
  });

  factory PromocoesModel.fromMap(Map<String, dynamic> map) {
    return PromocoesModel(
      id: map['id'],
      nome: map['nome'],
      descricao: map['descricao'],
      precoOriginal: (map['precoOriginal'] as num).toDouble(),
      precoPromocional: (map['precoPromocional'] as num).toDouble(),
      foto: map['foto'],
    );
  }
}
