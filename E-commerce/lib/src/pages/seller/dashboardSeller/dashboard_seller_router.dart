import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_page.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardSellerRouter {
  DashboardSellerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<DashboardSellerRepository>(
        create: (context) =>
            DashboardSellerRepository(restClient: context.read()),
      ),
      Provider<DashboardSellerController>(
        create: (context) => DashboardSellerController(
          context.read<DashboardSellerRepository>(),
        ),
      ),
    ],
    child: const DashboardSellerPage(),
  );
}
