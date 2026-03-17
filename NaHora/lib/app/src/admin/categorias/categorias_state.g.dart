// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categorias_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension CategoriasStatusMatch on CategoriasStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success}) {
    final v = this;
    if (v == CategoriasStatus.initial) {
      return initial();
    }

    if (v == CategoriasStatus.loading) {
      return loading();
    }

    if (v == CategoriasStatus.loaded) {
      return loaded();
    }

    if (v == CategoriasStatus.refresh) {
      return refresh();
    }

    if (v == CategoriasStatus.failure) {
      return failure();
    }

    if (v == CategoriasStatus.success) {
      return success();
    }

    throw Exception('CategoriasStatus.match failed, found no match for: $this');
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
    if (v == CategoriasStatus.initial && initial != null) {
      return initial();
    }

    if (v == CategoriasStatus.loading && loading != null) {
      return loading();
    }

    if (v == CategoriasStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == CategoriasStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == CategoriasStatus.failure && failure != null) {
      return failure();
    }

    if (v == CategoriasStatus.success && success != null) {
      return success();
    }

    return any();
  }
}
