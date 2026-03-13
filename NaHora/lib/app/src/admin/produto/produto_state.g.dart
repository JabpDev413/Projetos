// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'produto_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension ProdutosStatusMatch on ProdutosStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success}) {
    final v = this;
    if (v == ProdutosStatus.initial) {
      return initial();
    }

    if (v == ProdutosStatus.loading) {
      return loading();
    }

    if (v == ProdutosStatus.loaded) {
      return loaded();
    }

    if (v == ProdutosStatus.refresh) {
      return refresh();
    }

    if (v == ProdutosStatus.failure) {
      return failure();
    }

    if (v == ProdutosStatus.success) {
      return success();
    }

    throw Exception('ProdutosStatus.match failed, found no match for: $this');
  }

  T matchAny<T>(
      {required T Function() any,
      T Function()? initial,
      T Function()? loading,
      T Function()? loaded,
      T Function()? refresh,
      T Function()? failure,
      T Function()? success}) {
    final v = this;
    if (v == ProdutosStatus.initial && initial != null) {
      return initial();
    }

    if (v == ProdutosStatus.loading && loading != null) {
      return loading();
    }

    if (v == ProdutosStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == ProdutosStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == ProdutosStatus.failure && failure != null) {
      return failure();
    }

    if (v == ProdutosStatus.success && success != null) {
      return success();
    }

    return any();
  }
}
