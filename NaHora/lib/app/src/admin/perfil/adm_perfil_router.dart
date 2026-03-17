import 'package:flutter/widgets.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_controller.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_page.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_repository.dart';
import 'package:provider/provider.dart';

class AdmPerfilRouter {
  AdmPerfilRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<AdmPerfilRepository>(
        create: (context) => AdmPerfilRepository(restClient: context.read()),
      ),
      Provider<AdmPerfilController>(
        create: (context) =>
            AdmPerfilController(context.read<AdmPerfilRepository>()),
      ),
    ],
    child: const AdmPerfilPage(),
  );
}
