import 'package:flutter/material.dart';

class ThemeSistema {
  bool temaSistema(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
}
