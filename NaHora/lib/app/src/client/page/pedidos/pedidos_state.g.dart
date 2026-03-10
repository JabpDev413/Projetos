// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pedidos_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension PedidosStatusMatch on PedidosStatus {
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
    if (v == PedidosStatus.initial) {
      return initial();
    }

    if (v == PedidosStatus.loading) {
      return loading();
    }

    if (v == PedidosStatus.loaded) {
      return loaded();
    }

    if (v == PedidosStatus.refresh) {
      return refresh();
    }

    if (v == PedidosStatus.failure) {
      return failure();
    }

    if (v == PedidosStatus.success) {
      return success();
    }

    if (v == PedidosStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == PedidosStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('PedidosStatus.match failed, found no match for: $this');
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
    if (v == PedidosStatus.initial && initial != null) {
      return initial();
    }

    if (v == PedidosStatus.loading && loading != null) {
      return loading();
    }

    if (v == PedidosStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == PedidosStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == PedidosStatus.failure && failure != null) {
      return failure();
    }

    if (v == PedidosStatus.success && success != null) {
      return success();
    }

    if (v == PedidosStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == PedidosStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
