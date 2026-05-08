// ignore_for_file: use_build_context_synchronously

import 'package:ecommerce/src/models/categorias_model.dart';
import 'package:ecommerce/src/pages/customer/homeCustomer/home_customer_repository.dart';
import 'package:ecommerce/src/pages/customer/homeCustomer/home_customer_state.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class HomeCustomerController extends Cubit<HomeCustomerState> {
  final HomeCustomerRepository repository;
  HomeCustomerController(this.repository) : super(HomeCustomerState.initial());
  Future<List<CategoriasModel>> findAllCategorys(BuildContext context) async {
    emit(state.copyWith(status: HomeCustomerStatus.loading));
    try {
      if (Provider.of<AuthProvider>(context, listen: false).categoria != null) {
        emit(state.copyWith(status: HomeCustomerStatus.loaded));
        return [];
      }
      final categorys = await repository.findAllCategorys();
      Provider.of<AuthProvider>(
        context,
        listen: false,
      ).setCategoria(categoria: categorys);

      emit(state.copyWith(status: HomeCustomerStatus.loaded));
      return categorys;
    } catch (e) {
      Provider.of<AuthProvider>(
        context,
        listen: false,
      ).setCategoria(categoria: []);
      emit(
        state.copyWith(
          status: HomeCustomerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      return [];
    }
  }
}
