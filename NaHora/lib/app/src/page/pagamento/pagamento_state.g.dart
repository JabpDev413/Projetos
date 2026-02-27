// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagamento_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension PagamentoStatusMatch on PagamentoStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success,
      required T Function() atualizaSacola,
      required T Function() removerProduto}) {
    final v = this;
    if (v == PagamentoStatus.initial) {
      return initial();
    }

    if (v == PagamentoStatus.loading) {
      return loading();
    }

    if (v == PagamentoStatus.loaded) {
      return loaded();
    }

    if (v == PagamentoStatus.refresh) {
      return refresh();
    }

    if (v == PagamentoStatus.failure) {
      return failure();
    }

    if (v == PagamentoStatus.success) {
      return success();
    }

    if (v == PagamentoStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == PagamentoStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('PagamentoStatus.match failed, found no match for: $this');
  }

  T matchAny<T>(
      {required T Function() any,
      T Function()? initial,
      T Function()? loading,
      T Function()? loaded,
      T Function()? refresh,
      T Function()? failure,
      T Function()? success,
      T Function()? atualizaSacola,
      T Function()? removerProduto}) {
    final v = this;
    if (v == PagamentoStatus.initial && initial != null) {
      return initial();
    }

    if (v == PagamentoStatus.loading && loading != null) {
      return loading();
    }

    if (v == PagamentoStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == PagamentoStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == PagamentoStatus.failure && failure != null) {
      return failure();
    }

    if (v == PagamentoStatus.success && success != null) {
      return success();
    }

    if (v == PagamentoStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == PagamentoStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
