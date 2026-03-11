// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_adm_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension LoginAdmStatusMatch on LoginAdmStatus {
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
    if (v == LoginAdmStatus.initial) {
      return initial();
    }

    if (v == LoginAdmStatus.loading) {
      return loading();
    }

    if (v == LoginAdmStatus.loaded) {
      return loaded();
    }

    if (v == LoginAdmStatus.refresh) {
      return refresh();
    }

    if (v == LoginAdmStatus.failure) {
      return failure();
    }

    if (v == LoginAdmStatus.success) {
      return success();
    }

    if (v == LoginAdmStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == LoginAdmStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('LoginAdmStatus.match failed, found no match for: $this');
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
    if (v == LoginAdmStatus.initial && initial != null) {
      return initial();
    }

    if (v == LoginAdmStatus.loading && loading != null) {
      return loading();
    }

    if (v == LoginAdmStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == LoginAdmStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == LoginAdmStatus.failure && failure != null) {
      return failure();
    }

    if (v == LoginAdmStatus.success && success != null) {
      return success();
    }

    if (v == LoginAdmStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == LoginAdmStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
