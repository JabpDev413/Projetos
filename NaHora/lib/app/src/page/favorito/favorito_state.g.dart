// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorito_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension FavoritoStatusMatch on FavoritoStatus {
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
    if (v == FavoritoStatus.initial) {
      return initial();
    }

    if (v == FavoritoStatus.loading) {
      return loading();
    }

    if (v == FavoritoStatus.loaded) {
      return loaded();
    }

    if (v == FavoritoStatus.refresh) {
      return refresh();
    }

    if (v == FavoritoStatus.failure) {
      return failure();
    }

    if (v == FavoritoStatus.success) {
      return success();
    }

    if (v == FavoritoStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == FavoritoStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('FavoritoStatus.match failed, found no match for: $this');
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
    if (v == FavoritoStatus.initial && initial != null) {
      return initial();
    }

    if (v == FavoritoStatus.loading && loading != null) {
      return loading();
    }

    if (v == FavoritoStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == FavoritoStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == FavoritoStatus.failure && failure != null) {
      return failure();
    }

    if (v == FavoritoStatus.success && success != null) {
      return success();
    }

    if (v == FavoritoStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == FavoritoStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
