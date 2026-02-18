class Formaters {
  static String formatarCPFCNPJ(String valor) =>
      valor.replaceAll(RegExp(r'[^0-9]'), '');
  static String dataParaAPI(String valor) {
    final partes = valor.split('/');
    if (partes.length != 3) return "";
    return "${partes[2]}-${partes[1]}-${partes[0]}";
  }

  static String formatarTelefoneAPI(String valor) =>
      valor.replaceAll(RegExp(r'[^0-9]'), '');

  static String mascararTelefone(String telefone) {
    final numeros = telefone.replaceAll(RegExp(r'\D'), '');

    if (numeros.length < 3) return telefone;

    final ddd = numeros.substring(0, 2);
    final primeiro = numeros.substring(2, 3);
    final ocultos = '*' * (numeros.length - 3);

    return '($ddd) $primeiro$ocultos';
  }

  static String mascararEndereco(String endereco) {
    if (endereco.isEmpty) return endereco;

    final texto = endereco.trim();

    if (texto.length <= 7) return texto;

    final visivel = texto.substring(0, 7);
    final oculto = '*' * (texto.length - 7);

    return visivel + oculto;
  }
}
