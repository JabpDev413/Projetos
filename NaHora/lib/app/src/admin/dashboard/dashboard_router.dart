import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_controller.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_page.dart';
import 'package:nahora/app/src/admin/dashboard/dashboard_repository.dart';
import 'package:provider/provider.dart';

class DashboardRouter {
  DashboardRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<DashboardRepository>(
        create: (context) => DashboardRepository(restClient: context.read()),
      ),
      Provider<DashboardController>(
        create: (context) =>
            DashboardController(context.read<DashboardRepository>()),
      ),
    ],
    child: const DashboardPage(),
  );
}
