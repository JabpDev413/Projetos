import 'package:nahora/app/src/client/page/home/models/categorias_model.dart';
import 'package:nahora/app/src/client/page/home/models/promocoes_model.dart';

class HomeResponse {
  final List<CategoriasModel> produtosCategoria;
  final List<PromocoesModel> produtosPromocoes;

  HomeResponse({
    required this.produtosCategoria,
    required this.produtosPromocoes,
  });

  factory HomeResponse.fromMap(Map<String, dynamic> map) {
    return HomeResponse(
      produtosCategoria: (map['produtosCategoria'] as List)
          .map((e) => CategoriasModel.fromMap(e))
          .toList(),
      produtosPromocoes: (map['produtosPromocoes'] as List)
          .map((e) => PromocoesModel.fromMap(e))
          .toList(),
    );
  }
}
