// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce/src/pages/seller/homeSeller/home_seller_repository.dart';
import 'package:ecommerce/src/pages/seller/homeSeller/home_seller_state.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class HomeSellerController extends Cubit<HomeSellerState> {
  final HomeSellerRepository repository;
  HomeSellerController(this.repository) : super(HomeSellerState.initial());
  Future<void> findAllCategorys(BuildContext context) async {
    emit(state.copyWith(status: HomeSellerStatus.loading));
    try {
      if (Provider.of<AuthProvider>(context, listen: false).categoria != null) {
        emit(state.copyWith(status: HomeSellerStatus.loaded));
        return;
      }
      final categorys = await repository.findAllCategorys();
      Provider.of<AuthProvider>(
        context,
        listen: false,
      ).setCategoria(categoria: categorys);

      emit(state.copyWith(status: HomeSellerStatus.loaded));
    } catch (e) {
      Provider.of<AuthProvider>(
        context,
        listen: false,
      ).setCategoria(categoria: []);
      emit(
        state.copyWith(
          status: HomeSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> ativeStore(bool value, BuildContext context) async {
    emit(state.copyWith(status: HomeSellerStatus.loading));
    try {
      final response = await repository.ativeStore(value);
      Provider.of<AuthProvider>(
        context,
        listen: false,
      ).setAuthData(usuario: response);

      emit(state.copyWith(status: HomeSellerStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: HomeSellerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
