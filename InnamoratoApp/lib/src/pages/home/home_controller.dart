import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/src/pages/home/home_repository.dart';
import 'package:innamoratoapp/src/pages/home/home_state.dart';

class HomeController extends Cubit<HomeState> {
  final HomeRepository _homeRepository;

  HomeController(this._homeRepository) : super(HomeInitial());

  Future<List<Map<String, dynamic>>> buscarModalidades() async {
    try {
      emit(HomeInitial());

      final response = await _homeRepository.buscarModalidades();

      emit(HomeLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(HomeFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> buscarProdutosModalidade(
    int idModalidade,
  ) async {
    try {
      emit(HomeInitial());

      final response = await _homeRepository.buscarProdutosModalidade(
        idModalidade,
      );

      emit(HomeLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(HomeFailure(errorMessage: e.message));
      return [];
    }
  }
}
