import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:servicespro/core/env/env.dart';
import 'package:servicespro/core/http/my_http.dart';
import 'package:servicespro/services_pro_app.dart';
import 'package:servicespro/src/services/local_notificacao_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR');
  await Env.env.load();
  await LocalNotificacaoService.init();

  HttpOverrides.global = MyHttp();
  runApp(ServicesProApp());
}
