// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';

import 'package:nahora/app/src/admin/produto/models/adm_produtos_model.dart';

class AdmProdutosCategorias {
  List<AdmProdutosModel>? produtos;
  List<AdmCategoriasModel>? categorias;
  AdmProdutosCategorias({this.produtos, this.categorias});

  AdmProdutosCategorias copyWith({
    List<AdmProdutosModel>? produtos,
    List<AdmCategoriasModel>? categorias,
  }) {
    return AdmProdutosCategorias(
      produtos: produtos ?? this.produtos,
      categorias: categorias ?? this.categorias,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'produtos': produtos!.map((x) => x.toMap()).toList(),
      'categorias': categorias!.map((x) => x.toMap()).toList(),
    };
  }

  factory AdmProdutosCategorias.fromMap(Map<String, dynamic> map) {
    return AdmProdutosCategorias(
      produtos: map['produtos'] != null
          ? List<AdmProdutosModel>.from(
              map['produtos'].map((x) => AdmProdutosModel.fromMap(x)),
            )
          : [],
      categorias: map['categorias'] != null
          ? List<AdmCategoriasModel>.from(
              map['categorias'].map((x) => AdmCategoriasModel.fromMap(x)),
            )
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmProdutosCategorias.fromJson(String source) =>
      AdmProdutosCategorias.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'AdmProdutosCategorias(produtos: $produtos, categorias: $categorias)';

  @override
  bool operator ==(covariant AdmProdutosCategorias other) {
    if (identical(this, other)) return true;

    return listEquals(other.produtos, produtos) &&
        listEquals(other.categorias, categorias);
  }

  @override
  int get hashCode => produtos.hashCode ^ categorias.hashCode;
}
