import 'dart:io';

import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/env/env.dart';
import 'package:innamoratoapp/core/http/my_http.dart';
import 'package:innamoratoapp/src/innamorato_app.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR');
  await Env.env.load();
  HttpOverrides.global = MyHttp();
  runApp(const InnamoratoApp());
}
