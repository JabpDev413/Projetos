import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/src/pages/register/models/response_token.dart';
import 'package:innamoratoapp/src/pages/register/registrar_repository.dart';
import 'package:innamoratoapp/src/pages/register/registrar_state.dart';

class RegistrarController extends Cubit<RegistrarState> {
  final RegistrarRepository _registrarRepository;

  RegistrarController(this._registrarRepository) : super(RegistrarInitial());

  Future<ResponseToken> salvarMesa(String mesa) async {
    try {
      emit(RegistrarLoading());

      final response = await _registrarRepository.salvarMesa(mesa);

      emit(RegistrarSuccess());
      return response;
    } on RepositoryException catch (e) {
      emit(RegistrarFailure(errorMessage: e.message));
      return ResponseToken();
    }
  }
}
