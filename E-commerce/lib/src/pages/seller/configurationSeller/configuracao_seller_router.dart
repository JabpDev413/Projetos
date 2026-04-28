import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_page.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ConfiguracaoSellerRouter {
  ConfiguracaoSellerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<ConfiguracaoSellerRepository>(
        create: (context) =>
            ConfiguracaoSellerRepository(restClient: context.read()),
      ),
      Provider<ConfiguracaoSellerController>(
        create: (context) => ConfiguracaoSellerController(
          context.read<ConfiguracaoSellerRepository>(),
        ),
      ),
    ],
    child: const ConfiguracaoSellerPage(),
  );
}
