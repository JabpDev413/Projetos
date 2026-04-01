import 'package:flutter/services.dart';

class CpfCnpjInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text.replaceAll(
      RegExp(r'\D'),
      '',
    ); // Remove não-numéricos

    // Limita ao máximo de caracteres de um CNPJ
    if (text.length > 14) {
      text = text.substring(0, 14);
    }

    String formattedText = '';

    if (text.length <= 11) {
      // Formatação de CPF: 000.000.000-00
      for (var i = 0; i < text.length; i++) {
        if (i == 3 || i == 6) formattedText += '.';
        if (i == 9) formattedText += '-';
        formattedText += text[i];
      }
    } else {
      // Formatação de CNPJ: 00.000.000/0000-00
      for (var i = 0; i < text.length; i++) {
        if (i == 2 || i == 5) formattedText += '.';
        if (i == 8) formattedText += '/';
        if (i == 12) formattedText += '-';
        formattedText += text[i];
      }
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}
