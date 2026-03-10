import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/client/page/menu/menu_controllers.dart';
import 'package:nahora/app/src/client/page/menu/menu_page.dart';
import 'package:nahora/app/src/client/page/menu/menu_repository.dart';
import 'package:provider/provider.dart';

class MenuRouter {
  MenuRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<MenuRepository>(
        create: (context) => MenuRepository(restClient: context.read()),
      ),
      Provider<MenuControllers>(
        create: (context) => MenuControllers(context.read<MenuRepository>()),
      ),
    ],
    child: const MenuPage(),
  );
}
