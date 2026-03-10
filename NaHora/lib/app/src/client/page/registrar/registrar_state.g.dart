// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registrar_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension RegistrarStatusMatch on RegistrarStatus {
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
    if (v == RegistrarStatus.initial) {
      return initial();
    }

    if (v == RegistrarStatus.loading) {
      return loading();
    }

    if (v == RegistrarStatus.loaded) {
      return loaded();
    }

    if (v == RegistrarStatus.refresh) {
      return refresh();
    }

    if (v == RegistrarStatus.failure) {
      return failure();
    }

    if (v == RegistrarStatus.success) {
      return success();
    }

    if (v == RegistrarStatus.atualizaSacola) {
      return atualizaSacola();
    }

    if (v == RegistrarStatus.removerProduto) {
      return removerProduto();
    }

    throw Exception('RegistrarStatus.match failed, found no match for: $this');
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
    if (v == RegistrarStatus.initial && initial != null) {
      return initial();
    }

    if (v == RegistrarStatus.loading && loading != null) {
      return loading();
    }

    if (v == RegistrarStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == RegistrarStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == RegistrarStatus.failure && failure != null) {
      return failure();
    }

    if (v == RegistrarStatus.success && success != null) {
      return success();
    }

    if (v == RegistrarStatus.atualizaSacola && atualizaSacola != null) {
      return atualizaSacola();
    }

    if (v == RegistrarStatus.removerProduto && removerProduto != null) {
      return removerProduto();
    }

    return any();
  }
}
