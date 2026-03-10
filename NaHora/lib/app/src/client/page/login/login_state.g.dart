// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension LoginStatusMatch on LoginStatus {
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
    if (v == LoginStatus.initial) {
      return initial();
    }

    if (v == LoginStatus.loading) {
      return loading();
    }

    if (v == LoginStatus.loaded) {
      return loaded();
    }

    if (v == LoginStatus.refresh) {
      return refresh();
    }

    if (v == LoginStatus.failure) {
      return failure();
    }

    if (v == LoginStatus.success) {
      return success();
    }

    if (v == LoginStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == LoginStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('LoginStatus.match failed, found no match for: $this');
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
    if (v == LoginStatus.initial && initial != null) {
      return initial();
    }

    if (v == LoginStatus.loading && loading != null) {
      return loading();
    }

    if (v == LoginStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == LoginStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == LoginStatus.failure && failure != null) {
      return failure();
    }

    if (v == LoginStatus.success && success != null) {
      return success();
    }

    if (v == LoginStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == LoginStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
