import 'package:ecommerce/src/pages/customer/homeCustomer/home_customer_controller.dart';
import 'package:ecommerce/src/pages/customer/homeCustomer/home_customer_page.dart';
import 'package:ecommerce/src/pages/customer/homeCustomer/home_customer_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeCustomerRouter {
  HomeCustomerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<HomeCustomerRepository>(
        create: (context) => HomeCustomerRepository(restClient: context.read()),
      ),
      Provider<HomeCustomerController>(
        create: (context) =>
            HomeCustomerController(context.read<HomeCustomerRepository>()),
      ),
    ],
    child: const HomeCustomerPage(),
  );
}
