// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ClientTimelineItem {
  String? title;
  String? categoria;
  String? prestador;
  String? status;
  DateTime? dataPublicacao;
  DateTime? dataModificacao;
  DateTime? dataFinalizado;
  int? idPrestador;
  ClientTimelineItem({
    this.title,
    this.categoria,
    this.prestador,
    this.status,
    this.dataPublicacao,
    this.dataModificacao,
    this.dataFinalizado,
    this.idPrestador,
  });

  ClientTimelineItem copyWith({
    String? title,
    String? categoria,
    String? prestador,
    String? status,
    DateTime? dataPublicacao,
    DateTime? dataModificacao,
    DateTime? dataFinalizado,
    int? idPrestador,
  }) {
    return ClientTimelineItem(
      title: title ?? this.title,
      categoria: categoria ?? this.categoria,
      prestador: prestador ?? this.prestador,
      status: status ?? this.status,
      dataPublicacao: dataPublicacao ?? this.dataPublicacao,
      dataModificacao: dataModificacao ?? this.dataModificacao,
      dataFinalizado: dataFinalizado ?? this.dataFinalizado,
      idPrestador: idPrestador ?? this.idPrestador,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
      'categoria': categoria,
      'prestador': prestador,
      'status': status,
      'dataPublicacao': dataPublicacao != null
          ? "${dataPublicacao!.year.toString().padLeft(4, '0')}-"
                "${dataPublicacao?.month.toString().padLeft(2, '0')}-"
                "${dataPublicacao?.day.toString().padLeft(2, '0')}"
          : null,
      'dataModificacao': dataModificacao != null
          ? "${dataModificacao!.year.toString().padLeft(4, '0')}-"
                "${dataModificacao?.month.toString().padLeft(2, '0')}-"
                "${dataModificacao?.day.toString().padLeft(2, '0')}"
          : null,
      'dataFinalizado': dataFinalizado != null
          ? "${dataFinalizado!.year.toString().padLeft(4, '0')}-"
                "${dataFinalizado?.month.toString().padLeft(2, '0')}-"
                "${dataFinalizado?.day.toString().padLeft(2, '0')}"
          : null,
      'idPrestador': idPrestador,
    };
  }

  factory ClientTimelineItem.fromMap(Map<String, dynamic> map) {
    return ClientTimelineItem(
      title: map['title'] != null ? map['title'] as String : null,
      categoria: map['categoria'] != null ? map['categoria'] as String : null,
      prestador: map['prestador'] != null ? map['prestador'] as String : null,
      status: map['status'] != null ? map['status'] as String : null,
      dataPublicacao: map['dataPublicacao'] != null
          ? DateTime.parse(map['dataPublicacao'])
          : null,
      dataModificacao: map['dataModificacao'] != null
          ? DateTime.parse(map['dataModificacao'])
          : null,
      dataFinalizado: map['dataFinalizado'] != null
          ? DateTime.parse(map['dataFinalizado'])
          : null,
      idPrestador: map['idPrestador'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory ClientTimelineItem.fromJson(String source) =>
      ClientTimelineItem.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ClientTimelineItem(title: $title, categoria: $categoria, prestador: $prestador, status: $status, dataPublicacao: $dataPublicacao, dataModificacao: $dataModificacao, dataFinalizado: $dataFinalizado,idPrestador: $idPrestador)';
  }

  @override
  bool operator ==(covariant ClientTimelineItem other) {
    if (identical(this, other)) return true;

    return other.title == title &&
        other.categoria == categoria &&
        other.prestador == prestador &&
        other.status == status &&
        other.dataPublicacao == dataPublicacao &&
        other.dataModificacao == dataModificacao &&
        other.dataFinalizado == dataFinalizado &&
        other.idPrestador == idPrestador;
  }

  @override
  int get hashCode {
    return title.hashCode ^
        categoria.hashCode ^
        prestador.hashCode ^
        status.hashCode ^
        dataPublicacao.hashCode ^
        dataModificacao.hashCode ^
        dataFinalizado.hashCode ^
        idPrestador.hashCode;
  }
}
