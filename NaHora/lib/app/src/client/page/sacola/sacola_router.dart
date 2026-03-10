import 'package:flutter/widgets.dart';
import 'package:nahora/app/core/rest_client/rest_client.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_controller.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_page.dart';
import 'package:nahora/app/src/client/page/sacola/sacola_repository.dart';
import 'package:provider/provider.dart';

class SacolaRouter {
  SacolaRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<SacolaController>(
        create: (context) => SacolaController(context.read<SacolaRepository>()),
      ),
      Provider<SacolaRepository>(
        create: (context) =>
            SacolaRepository(restClient: context.read<RestClient>()),
      ),
    ],
    child: const SacolaPage(),
  );
}
