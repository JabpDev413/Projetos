import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/src/pages/home/home_repository.dart';
import 'package:innamorato/src/pages/home/home_state.dart';

class HomeController extends Cubit<HomeState> {
  final HomeRepository _homeRepository;

  HomeController(this._homeRepository) : super(HomeInitial());

  Future<List<Map<String, dynamic>>> buscarPedidos() async {
    try {
      emit(HomeLoading());

      final response = await _homeRepository.buscarPedidos();

      emit(HomeLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(HomeFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<bool> cancelarPedido(int nrPedido, String mesa) async {
    try {
      emit(HomeLoading());

      final response = await _homeRepository.cancelarPedido(nrPedido, mesa);

      emit(HomeSuccess());
      return response;
    } on RepositoryException catch (e) {
      emit(HomeFailure(errorMessage: e.message));
      return false;
    }
  }

  Future<bool> entregarPedido(int nrPedido, String mesa) async {
    try {
      emit(HomeLoading());

      final response = await _homeRepository.entregarPedido(nrPedido, mesa);

      emit(HomeSuccess());
      return response;
    } on RepositoryException catch (e) {
      emit(HomeFailure(errorMessage: e.message));
      return false;
    }
  }
}
