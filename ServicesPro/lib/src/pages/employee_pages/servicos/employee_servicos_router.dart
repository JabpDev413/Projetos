import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_controller.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_repository.dart';
import 'package:servicespro/src/pages/employee_pages/servicos/employee_servicos_screen.dart';

class EmployeeServicosRouter {
  EmployeeServicosRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<EmployeeServicosRepository>(
        create: (context) =>
            EmployeeServicosRepository(restClient: context.read()),
      ),
      Provider<EmployeeServicosController>(
        create: (context) => EmployeeServicosController(
          context.read<EmployeeServicosRepository>(),
        ),
      ),
    ],
    child: const EmployeeServicosScreen(),
  );
}
