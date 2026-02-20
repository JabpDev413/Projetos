import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/src/models/usuario_model.dart';
import 'package:servicespro/src/providers/auth_provider.dart';
import 'package:servicespro/src/widgets/client/finalizar_servico/avaliacao_client_employee.dart';
import 'package:servicespro/src/widgets/custom_button.dart';
import 'package:servicespro/src/widgets/perfil/card_perfil.dart';

class PerfilScreen extends StatefulWidget {
  const PerfilScreen({super.key});

  @override
  State<PerfilScreen> createState() => _PerfilScreenState();
}

class _PerfilScreenState extends State<PerfilScreen> {
  late UsuarioModel usuarioModel;
  NetworkImage foto = NetworkImage("");

  @override
  void initState() {
    super.initState();
    usuarioModel = UsuarioModel();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        usuarioModel = Provider.of<AuthProvider>(
          context,
          listen: false,
        ).usuarioModel;
        if (usuarioModel.foto != null) {
          foto = NetworkImage(
            usuarioModel.foto!,
            headers: {
              "Authorization":
                  "Bearer ${Provider.of<AuthProvider>(context, listen: false).token}",
            },
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Center(
            child: Column(
              children: [
                CircleAvatar(
                  // ignore: deprecated_member_use
                  backgroundColor: ColorsConstants.secundaryColor.withOpacity(
                    0.3,
                  ),
                  radius: 60,
                  backgroundImage: foto,

                  child: usuarioModel.foto == null ? Text(getNome()) : null,
                ),
                const SizedBox(height: 14),
                Text(
                  usuarioModel.nome ?? "",
                  style: context.cusotomFontes.black.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 5),
                AvaliacaoClientEmployee(
                  rating: usuarioModel.avalicao?.toInt() ?? 0,
                  size: 25,
                  activeColor: ServiceColors.reformaConstrucao,
                  inactiveColor: ServiceColors.servicosAdministrativos,
                ),
                const SizedBox(height: 5),
                Text(
                  " Média ${usuarioModel.avalicao}",
                  style: context.cusotomFontes.light.copyWith(fontSize: 14),
                ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: () {
                    if (usuarioModel.tipoUsuario == "Cliente") {
                      Navigator.of(context).pushNamed(
                        Rotas.clientPerfil,
                        arguments: {"usuarioModel": usuarioModel},
                      );
                    } else {
                      // Navigator.of(context).pushNamed(Rotas.employeePerfil);
                    }
                  },
                  child: CardPerfil(
                    isDark: isDark,
                    titulo: "Meus Dados",
                    descricao: "Alterar e visualizar meus dados e avaliações.",
                  ),
                ),
                // const SizedBox(height: 14),
                // InkWell(
                //   onTap: () {
                //     Navigator.of(context).pushNamed(Rotas.suporte);
                //   },
                //   child: CardPerfil(
                //     isDark: isDark,
                //     titulo: "Ajuda e Suporte",
                //     descricao: "Central de atendimento.",
                //     iconeTitulo: Icon(
                //       Icons.help_outline,
                //       size: 25,
                //       color: ServiceColors.fitnessBem,
                //     ),
                //     // ignore: deprecated_member_use
                //     backgroundColor: ServiceColors.mudancaTransporte
                //         .withOpacity(0.15),
                //   ),
                // ),
                const SizedBox(height: 34),

                CustomButton(
                  label: "Sair da Conta",
                  style: context.cusotomFontes.bold.copyWith(
                    color: ColorsConstants.iconeErrorColor,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  width: context.percentWidth(1),
                  backgroundColor: WidgetStateProperty.all(
                    // ignore: deprecated_member_use
                    ColorsConstants.iconeErrorColor.withOpacity(0.40),
                  ),
                  onPressed: () async {
                    Provider.of<AuthProvider>(context, listen: false).logout();
                    if (!mounted) return;
                    Navigator.of(context).pushReplacementNamed(Rotas.login);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String getNome() {
    if (usuarioModel.nome!.isEmpty || usuarioModel.nome == null) {
      return "";
    }
    String nomefinal = "";
    List<String> nomes = usuarioModel.nome!.split(" ");
    if (nomes.length > 1) {
      nomefinal = '${nomes[0][0]}${nomes[nomes.length - 1][0]}';
    } else {
      try {
        nomefinal = nomes[0].substring(0, 2);
      } catch (e) {
        nomefinal = usuarioModel.nome!;
      }
    }
    return nomefinal;
  }
}
