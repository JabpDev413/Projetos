import 'dart:io';

import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/env/env.dart';
import 'package:innamoratoapp/core/http/my_http.dart';
import 'package:innamoratoapp/src/innamorato_app.dart';
import 'package:innamoratoapp/src/providers/local_notificacao_provider.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:overlay_support/overlay_support.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR');
  await Env.env.load();
  await LocalNotificacaoProvider.init();
  HttpOverrides.global = MyHttp();
  runApp(OverlaySupport.global(child: InnamoratoApp()));
}
