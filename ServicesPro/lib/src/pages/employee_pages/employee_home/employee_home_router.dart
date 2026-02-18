import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_controller.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_repository.dart';
import 'package:servicespro/src/pages/employee_pages/employee_home/employee_home_screen.dart';

class EmployeeHomeRouter {
  EmployeeHomeRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<EmployeeHomeRepository>(
        create: (context) => EmployeeHomeRepository(restClient: context.read()),
      ),
      Provider<EmployeeHomeController>(
        create: (context) =>
            EmployeeHomeController(context.read<EmployeeHomeRepository>()),
      ),
    ],
    child: const EmployeeHomeScreen(),
  );
}
