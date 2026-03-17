import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:nahora/app/src/client/models/produto_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/menu/menu_state.dart';
import 'package:nahora/app/src/client/page/menu/menu_repository.dart';

class MenuControllers extends Cubit<MenuState> {
  final MenuRepository _repository;
  MenuControllers(this._repository) : super(MenuState.initial());

  void adicionaProdutoSacola(ProdutoModel produto) {
    try {
      final novaSacola = List<SacolaModel>.from(state.sacola ?? []);

      final int id = produto.id ?? 0;
      final double preco = (produto.preco as num).toDouble();

      final pos = novaSacola.indexWhere((item) => item.produtoId == id);

      if (pos != -1) {
        novaSacola[pos].quantidade += 1;
      } else {
        novaSacola.add(SacolaModel(produtoId: id, quantidade: 1, preco: preco));
      }

      emit(state.copyWith(sacola: novaSacola));
    } catch (e, s) {
      log("Erro ao adicionar produto: $e \n $s");
    }
  }

  void removeProdutoSacola(int produtoId) {
    try {
      final novaSacola = List<SacolaModel>.from(state.sacola ?? []);

      final pos = novaSacola.indexWhere((item) => item.produtoId == produtoId);

      if (pos != -1) {
        final item = novaSacola[pos];

        if (item.quantidade > 1) {
          item.quantidade -= 1;
        } else {
          novaSacola.removeAt(pos);
        }

        emit(state.copyWith(sacola: novaSacola));
      }
    } catch (e, s) {
      log("Erro ao remover produto: $e \n $s");
    }
  }

  void setSacola(List<SacolaModel> novaSacola) {
    emit(state.copyWith(sacola: List<SacolaModel>.from(novaSacola)));
  }

  List<SacolaModel> getSacola() {
    return List<SacolaModel>.from(state.sacola ?? []);
  }
}
