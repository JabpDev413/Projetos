// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce/src/dto/request/usuario_registro_dto_request.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_state.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class ConfiguracaoSellerController extends Cubit<ConfiguracaoSellerState> {
  final ConfiguracaoSellerRepository repository;
  ConfiguracaoSellerController(this.repository)
    : super(ConfiguracaoSellerState.initial());

  Future<void> editUsuario(
    UsuarioRegistroDtoRequest body,
    BuildContext context,
  ) async {
    emit(state.copyWith(status: ConfiguracaoSellerStatus.loading));
    try {
      final response = await repository.editUsuario(body);
      Provider.of<AuthProvider>(
        context,
        listen: false,
      ).setAuthData(usuario: response);

      emit(state.copyWith(status: ConfiguracaoSellerStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: ConfiguracaoSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
