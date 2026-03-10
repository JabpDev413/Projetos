// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notificacao_state.dart';

// **************************************************************************
// MatchExtensionGenerator
// **************************************************************************

extension NotificacaoStatusMatch on NotificacaoStatus {
  T match<T>(
      {required T Function() initial,
      required T Function() loading,
      required T Function() loaded,
      required T Function() refresh,
      required T Function() failure,
      required T Function() success}) {
    final v = this;
    if (v == NotificacaoStatus.initial) {
      return initial();
    }

    if (v == NotificacaoStatus.loading) {
      return loading();
    }

    if (v == NotificacaoStatus.loaded) {
      return loaded();
    }

    if (v == NotificacaoStatus.refresh) {
      return refresh();
    }

    if (v == NotificacaoStatus.failure) {
      return failure();
    }

    if (v == NotificacaoStatus.success) {
      return success();
    }

    throw Exception(
        'NotificacaoStatus.match failed, found no match for: $this');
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
    if (v == NotificacaoStatus.initial && initial != null) {
      return initial();
    }

    if (v == NotificacaoStatus.loading && loading != null) {
      return loading();
    }

    if (v == NotificacaoStatus.loaded && loaded != null) {
      return loaded();
    }

    if (v == NotificacaoStatus.refresh && refresh != null) {
      return refresh();
    }

    if (v == NotificacaoStatus.failure && failure != null) {
      return failure();
    }

    if (v == NotificacaoStatus.success && success != null) {
      return success();
    }

    return any();
  }
}
