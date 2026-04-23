import 'dart:ui';

sealed class CustomColors {
  static const primaryColor = Color(
    0xff1a1a2e,
  ); //Uso em AppBar, Botões Principais, Títulos
  static const actionsColor = Color(
    0xffffd700,
  ); //Uso em CTAs, Botão "Comprar", Alertas de Promoção
  static const backgroundColor = Color(0xfffdfeff); // fundo
  static const screenColor = Color(
    0xfff5f7fa,
  ); // Cinza gelo para destacar os cards brancos
  static const backgroundWidgetColor = Color(0xFF34344E);

  static const black = Color(0xFF171C26);
}
