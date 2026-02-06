import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_repository.dart';
import 'package:innamorato/src/pages/modalidade/modalidade_state.dart';

class ModalidadeController extends Cubit<ModalidadeState> {
  final ModalidadeRepository _modalidadeRepository;

  ModalidadeController(this._modalidadeRepository) : super(ModalidadeInitial());

  Future<void> registrarModalidade(String nome, int id) async {
    try {
      emit(ModalidadeInitial());

      await _modalidadeRepository.registrarModalidade(nome, id);
      emit(ModalidadeSuccess());
    } on RepositoryException catch (e) {
      emit(ModalidadeFailure(errorMessage: e.message));
    }
  }

  Future<List<Map<String, dynamic>>> buscarModalidade() async {
    try {
      emit(ModalidadeInitial());

      final response = await _modalidadeRepository.busacrModalidade();

      emit(ModalidadeLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ModalidadeFailure(errorMessage: e.message));
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> buscarCardapio() async {
    try {
      emit(ModalidadeInitial());

      final response = await _modalidadeRepository.busacrCardapio();

      emit(ModalidadeLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ModalidadeFailure(errorMessage: e.message));
      return [];
    }
  }
}
