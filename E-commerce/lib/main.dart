import 'dart:io';

import 'package:ecommerce/core/env/env.dart';
import 'package:ecommerce/core/http/my_http.dart';
import 'package:ecommerce/ecommerce_app.dart';
import 'package:flutter/material.dart';

void main() async {
  await Env.env.load();
  HttpOverrides.global = MyHttp();

  runApp(const EcommerceApp());
}
