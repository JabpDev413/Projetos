// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adm_perfil_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension AdmPerfilStatusMatch on AdmPerfilStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success}) {
    final v = this;
    if (v == AdmPerfilStatus.initial) {
      return initial();
    }

    if (v == AdmPerfilStatus.loading) {
      return loading();
    }

    if (v == AdmPerfilStatus.loaded) {
      return loaded();
    }

    if (v == AdmPerfilStatus.refresh) {
      return refresh();
    }

    if (v == AdmPerfilStatus.failure) {
      return failure();
    }

    if (v == AdmPerfilStatus.success) {
      return success();
    }

    throw Exception('AdmPerfilStatus.match failed, found no match for: $this');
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
    if (v == AdmPerfilStatus.initial && initial != null) {
      return initial();
    }

    if (v == AdmPerfilStatus.loading && loading != null) {
      return loading();
    }

    if (v == AdmPerfilStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == AdmPerfilStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == AdmPerfilStatus.failure && failure != null) {
      return failure();
    }

    if (v == AdmPerfilStatus.success && success != null) {
      return success();
    }

    return any();
  }
}
