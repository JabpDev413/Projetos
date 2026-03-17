// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pagamentos_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension PagamentosStatusMatch on PagamentosStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success}) {
    final v = this;
    if (v == PagamentosStatus.initial) {
      return initial();
    }

    if (v == PagamentosStatus.loading) {
      return loading();
    }

    if (v == PagamentosStatus.loaded) {
      return loaded();
    }

    if (v == PagamentosStatus.refresh) {
      return refresh();
    }

    if (v == PagamentosStatus.failure) {
      return failure();
    }

    if (v == PagamentosStatus.success) {
      return success();
    }

    throw Exception('PagamentosStatus.match failed, found no match for: $this');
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
    if (v == PagamentosStatus.initial && initial != null) {
      return initial();
    }

    if (v == PagamentosStatus.loading && loading != null) {
      return loading();
    }

    if (v == PagamentosStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == PagamentosStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == PagamentosStatus.failure && failure != null) {
      return failure();
    }

    if (v == PagamentosStatus.success && success != null) {
      return success();
    }

    return any();
  }
}
