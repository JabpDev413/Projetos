import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/exceptions/repository_exception.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_repository.dart';
import 'package:innamorato/src/pages/cardapio/cardapio_state.dart';

class CardapioController extends Cubit<CardapioState> {
  final CardapioRepository _cardapioRepository;

  CardapioController(this._cardapioRepository) : super(CardapioInitial());

  Future<void> registrarCardapio(String nome) async {
    try {
      emit(CardapioInitial());

      await _cardapioRepository.registrarCardapio(nome);
      emit(CardapioSuccess());
    } on RepositoryException catch (e) {
      emit(CardapioFailure(errorMessage: e.message));
    }
  }

  Future<List<Map<String, dynamic>>> buscarCardapio() async {
    try {
      emit(CardapioInitial());

      final response = await _cardapioRepository.busacrCardapio();

      emit(CardapioLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(CardapioFailure(errorMessage: e.message));
      return [];
    }
  }
}
