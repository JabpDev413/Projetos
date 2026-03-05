import 'package:bloc/bloc.dart';
import 'package:nahora/app/src/page/perfil/perfil_repository.dart';
import 'package:nahora/app/src/page/perfil/perfil_state.dart';

class PerfilController extends Cubit<PerfilState> {
  final PerfilRepository _repository;
  PerfilController(this._repository) : super(PerfilState.initial());

  // Future<void> listarProdutoAtivosEPromocoes() async {
  //   try {
  //     emit(state.copyWith(status: SacolaStatus.loading));

  //     final response = await _repository.listarProdutoAtivosEPromocoes();

  //     emit(state.copyWith(status: SacolaStatus.loaded, SacolaResponse: response));
  //   } on RepositoryException catch (e, s) {
  //     log(
  //       "ErrorExceptionControllerBuscaProdutosEspecificas: $e \n Stracktrace: $s",
  //     );
  //     emit(state.copyWith(status: SacolaStatus.failure));
  //   }
  // }
}
