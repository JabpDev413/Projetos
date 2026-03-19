// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entregador_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension EntregadorStatusMatch on EntregadorStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success}) {
    final v = this;
    if (v == EntregadorStatus.initial) {
      return initial();
    }

    if (v == EntregadorStatus.loading) {
      return loading();
    }

    if (v == EntregadorStatus.loaded) {
      return loaded();
    }

    if (v == EntregadorStatus.refresh) {
      return refresh();
    }

    if (v == EntregadorStatus.failure) {
      return failure();
    }

    if (v == EntregadorStatus.success) {
      return success();
    }

    throw Exception('EntregadorStatus.match failed, found no match for: $this');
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
    if (v == EntregadorStatus.initial && initial != null) {
      return initial();
    }

    if (v == EntregadorStatus.loading && loading != null) {
      return loading();
    }

    if (v == EntregadorStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == EntregadorStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == EntregadorStatus.failure && failure != null) {
      return failure();
    }

    if (v == EntregadorStatus.success && success != null) {
      return success();
    }

    return any();
  }
}
