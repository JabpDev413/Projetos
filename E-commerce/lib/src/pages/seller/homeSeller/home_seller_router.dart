import 'package:ecommerce/src/pages/seller/homeSeller/home_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/homeSeller/home_seller_page.dart';
import 'package:ecommerce/src/pages/seller/homeSeller/home_seller_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSellerRouter {
  HomeSellerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<HomeSellerRepository>(
        create: (context) => HomeSellerRepository(restClient: context.read()),
      ),
      Provider<HomeSellerController>(
        create: (context) =>
            HomeSellerController(context.read<HomeSellerRepository>()),
      ),
    ],
    child: const HomeSellerPage(),
  );
}
