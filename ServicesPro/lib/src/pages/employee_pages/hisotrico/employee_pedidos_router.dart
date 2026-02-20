import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_controller.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_repository.dart';
import 'package:servicespro/src/pages/employee_pages/hisotrico/employee_pedidos_screen.dart';

class EmployeePedidosRouter {
  EmployeePedidosRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<EmployeePedidosRepository>(
        create: (context) =>
            EmployeePedidosRepository(restClient: context.read()),
      ),
      Provider<EmployeePedidosController>(
        create: (context) => EmployeePedidosController(
          context.read<EmployeePedidosRepository>(),
        ),
      ),
    ],
    child: const EmployeePedidosScreen(),
  );
}
