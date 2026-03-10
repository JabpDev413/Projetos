// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension PerfilStatusMatch on PerfilStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() success,
      required T Function() failure}) {
    final v = this;
    if (v == PerfilStatus.initial) {
      return initial();
    }

    if (v == PerfilStatus.loading) {
      return loading();
    }

    if (v == PerfilStatus.loaded) {
      return loaded();
    }

    if (v == PerfilStatus.refresh) {
      return refresh();
    }

    if (v == PerfilStatus.success) {
      return success();
    }

    if (v == PerfilStatus.failure) {
      return failure();
    }

    throw Exception('PerfilStatus.match failed, found no match for: $this');
  }

  T matchAny<T>(
      {required T Function() any,
      T Function()? initial,
      T Function()? loading,
      T Function()? loaded,
      T Function()? refresh,
      T Function()? success,
      T Function()? failure}) {
    final v = this;
    if (v == PerfilStatus.initial && initial != null) {
      return initial();
    }

    if (v == PerfilStatus.loading && loading != null) {
      return loading();
    }

    if (v == PerfilStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == PerfilStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == PerfilStatus.success && success != null) {
      return success();
    }

    if (v == PerfilStatus.failure && failure != null) {
      return failure();
    }

    return any();
  }
}
