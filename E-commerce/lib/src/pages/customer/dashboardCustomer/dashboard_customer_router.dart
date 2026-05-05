import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_controller.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_page.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardCustomerRouter {
  DashboardCustomerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<DashboardCustomerRepository>(
        create: (context) =>
            DashboardCustomerRepository(restClient: context.read()),
      ),
      Provider<DashboardCustomerController>(
        create: (context) => DashboardCustomerController(
          context.read<DashboardCustomerRepository>(),
        ),
      ),
    ],
    child: const DashboardCustomerPage(),
  );
}
