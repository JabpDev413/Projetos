// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sacola_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension SacolaStatusMatch on SacolaStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() success,
      required T Function() failure,
      required T Function() atualizaSacola,
      required T Function() removerProduto}) {
    final v = this;
    if (v == SacolaStatus.initial) {
      return initial();
    }

    if (v == SacolaStatus.loading) {
      return loading();
    }

    if (v == SacolaStatus.loaded) {
      return loaded();
    }

    if (v == SacolaStatus.refresh) {
      return refresh();
    }

    if (v == SacolaStatus.success) {
      return success();
    }

    if (v == SacolaStatus.failure) {
      return failure();
    }

    if (v == SacolaStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == SacolaStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('SacolaStatus.match failed, found no match for: $this');
  }

  T matchAny<T>(
      {required T Function() any,
      T Function()? initial,
      T Function()? loading,
      T Function()? loaded,
      T Function()? refresh,
      T Function()? success,
      T Function()? failure,
      T Function()? atualizaSacola,
      T Function()? removerProduto}) {
    final v = this;
    if (v == SacolaStatus.initial && initial != null) {
      return initial();
    }

    if (v == SacolaStatus.loading && loading != null) {
      return loading();
    }

    if (v == SacolaStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == SacolaStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == SacolaStatus.success && success != null) {
      return success();
    }

    if (v == SacolaStatus.failure && failure != null) {
      return failure();
    }

    if (v == SacolaStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == SacolaStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
