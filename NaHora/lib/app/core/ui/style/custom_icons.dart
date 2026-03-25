// ignore_for_file: deprecated_member_use

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

sealed class CustomIcons {
  static const dashboardOn = 'assets/ico/dashboard.png';
  static const dashboardOff = 'assets/ico/dashboardOff.png';
  static const categoriaOn = 'assets/ico/categoriaOn.png';
  static const categoriaOff = 'assets/ico/categoriaOff.png';
  static const perfilOn = 'assets/ico/perfilOn.png';
  static const perfilOff = 'assets/ico/perfilOff.png';
  static const produtosOn = 'assets/ico/produtosOn.png';
  static const produtosOff = 'assets/ico/produtosOff.png';
  static const painel = 'assets/ico/painel.png';
  static const preparo = 'assets/ico/preparo.png';
  static const entrega = 'assets/ico/entrega.png';
  static const order = 'assets/ico/order.png';
  static const pagamento = 'assets/ico/pagamento.png';
  static const entregador = 'assets/ico/entregador.png';
}

class IconMapper {
  static FaIconData getIcon(String? nomeDoBanco) {
    switch (nomeDoBanco?.toLowerCase().trim()) {
      case 'burger':
        return FontAwesomeIcons.burger;
      case 'pizza':
        return FontAwesomeIcons.pizzaSlice;
      case 'drink':
        return FontAwesomeIcons.glassWater;
      case 'icecream':
        return FontAwesomeIcons.iceCream;
      case 'coffee':
        return FontAwesomeIcons.coffee;
      case 'beer':
        return FontAwesomeIcons.beerMugEmpty;
      case 'motorcycle':
        return FontAwesomeIcons.motorcycle;
      case 'store':
        return FontAwesomeIcons.store;
      default:
        return FontAwesomeIcons
            .utensils; // Ícone padrão caso venha vazio ou errado
    }
  }
}
