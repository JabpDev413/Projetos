// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_mobile.dart';
import 'package:nahora/app/src/admin/dashboard/widgets/adm_web.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 800;

        return Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Dashboard de Pedidos",
                    style: context.cusotomFontes.textExtraBold.copyWith(
                      color: ColorsConstants.primaryColor,
                      fontSize: 24,
                    ),
                  ),
                  Text(
                    "Gerenciamento dos pedidos em tempo real",
                    style: context.cusotomFontes.textRegular.copyWith(
                      color: ColorsConstants.primaryColor.withOpacity(0.5),
                      fontSize: 16,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: isMobile
                        ? SingleChildScrollView(
                            //! mobile ////////////////////////////////////////////
                            child: AdmMobile(),
                          )
                        //! web ////////////////////////////////////////////
                        : AdmWeb(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
