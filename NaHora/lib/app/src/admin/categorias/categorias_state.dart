import 'package:match/match.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';

part 'categorias_state.g.dart';

@match
enum CategoriasStatus { initial, loading, loaded, refresh, failure, success }

class CategoriasState {
  final CategoriasStatus status;
  final String? errorMessage;
  final List<AdmCategoriasModel>? categorias;

  CategoriasState.initial()
    : status = CategoriasStatus.initial,
      errorMessage = null,
      categorias = [];

  CategoriasState({required this.status, this.errorMessage, this.categorias});

  CategoriasState copyWith({
    CategoriasStatus? status,
    String? errorMessage,
    List<AdmCategoriasModel>? categorias,
  }) {
    return CategoriasState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      categorias: categorias ?? this.categorias,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, categorias];
  }
}
