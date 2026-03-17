import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/models/produto_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/home/home_state.dart';
import 'package:nahora/app/src/client/page/home/home_repository.dart';

class HomeController extends Cubit<HomeState> {
  final HomeRepository _repository;
  HomeController(this._repository) : super(HomeState.initial());

  Future<void> listarProdutoAtivosEPromocoes() async {
    try {
      emit(state.copyWith(status: HomeStatus.loading));

      final response = await _repository.listarProdutoAtivosEPromocoes();

      emit(state.copyWith(status: HomeStatus.loaded, homeResponse: response));
    } on RepositoryException catch (e, s) {
      log(
        "ErrorExceptionControllerBuscaProdutosEspecificas: $e \n Stracktrace: $s",
      );
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }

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

  int get totalItens =>
      state.sacola?.fold(0, (total, item) => total! + item.quantidade) ?? 0;

  double get valorTotal =>
      state.sacola?.fold(
        0.0,
        (total, item) => total! + (item.preco * item.quantidade),
      ) ??
      0.0;

  void setSacola(List<SacolaModel> novaSacola) {
    emit(state.copyWith(sacola: List<SacolaModel>.from(novaSacola)));
  }
}
