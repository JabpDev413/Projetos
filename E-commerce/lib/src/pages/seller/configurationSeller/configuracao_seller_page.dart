// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:developer';

import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/dto/request/usuario_registro_dto_request.dart';
import 'package:ecommerce/src/models/usuario_model.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/configuracao_seller_state.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/widgets/widget_cofigaracao_web.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/widgets/widget_configuracao_android.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:ecommerce/src/widgets/widgest_show_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

class ConfiguracaoSellerPage extends StatefulWidget {
  const ConfiguracaoSellerPage({super.key});

  @override
  State<ConfiguracaoSellerPage> createState() => _ConfiguracaoSellerPageState();
}

class _ConfiguracaoSellerPageState
    extends BaseState<ConfiguracaoSellerPage, ConfiguracaoSellerController> {
  String versao = '';
  final campoController = TextEditingController();
  Uint8List? fotoSelecionada;
  String? fotoBase64;
  late String fotoAtual;
  final ImagePicker _picker = ImagePicker();
  late UsuarioModel usuario;

  @override
  void initState() {
    super.initState();
    fotoAtual =
        Provider.of<AuthProvider>(context, listen: false).usuario?.avatar ?? "";
    usuario = Provider.of<AuthProvider>(context, listen: false).usuario!;
    buscaVersao();
  }

  @override
  void dispose() {
    campoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfiguracaoSellerController, ConfiguracaoSellerState>(
      listener: (context, state) {
        switch (state.status) {
          case ConfiguracaoSellerStatus.loading:
            showLoader();
            break;
          case ConfiguracaoSellerStatus.failure:
            showError(
              state.errorMessage ?? "Erro não informado!",
              _getAlignment(),
            );
            hideLoader();
            break;
          case ConfiguracaoSellerStatus.success:
            hideLoader();
            break;
          case ConfiguracaoSellerStatus.loaded:
            hideLoader();
            break;
          default:
            hideLoader();
        }
      },
      builder: (context, state) {
        return _buildPlatformLoading();
      },
    );
  }

  Widget _buildPlatformLoading() {
    final width = MediaQuery.of(context).size.width;
    // 1. Verificação PRIORITÁRIA: WEB
    if (width < 850) {
      return SingleChildScrollView(
        child: WidgetConfiguracaoAndroid(
          isNotificacaoAtiva: usuario.alertPushNotification,
          onChangedNotificacao: (value) async {
            UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
              name: usuario.name,
              role: usuario.role == 'CUSTOMER' ? true : false,
              avatar: "",
              email: usuario.email,
              password: '',
              taxId: usuario.taxId,
              nomeLoja: usuario.nameStore,
              endereco: usuario.endereco,
              telefone: usuario.telefone,
              alertEmail: usuario.alertEmail,
              alertPushNotification: usuario.alertPushNotification,
            );
            body = body.copyWith(alertPushNotification: value);

            await controller.editUsuario(body, context);
            final authProvider = Provider.of<AuthProvider>(
              context,
              listen: false,
            );

            setState(() {
              // Atualiza a variável local com o novo estado do provider
              usuario = authProvider.usuario!;
            });
          },
          isNotificacaoEmial: usuario.alertEmail,

          onChangedNotificacaoEmail: (value) async {
            UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
              name: usuario.name,
              role: usuario.role == 'CUSTOMER' ? true : false,
              avatar: "",
              email: usuario.email,
              password: '',
              taxId: usuario.taxId,
              nomeLoja: usuario.nameStore,
              endereco: usuario.endereco,
              telefone: usuario.telefone,
              alertEmail: usuario.alertEmail,
              alertPushNotification: usuario.alertPushNotification,
            );
            body = body.copyWith(alertEmail: value);

            await controller.editUsuario(body, context);
            final authProvider = Provider.of<AuthProvider>(
              context,
              listen: false,
            );

            setState(() {
              // Atualiza a variável local com o novo estado do provider
              usuario = authProvider.usuario!;
            });
          },
          versao: versao,
          onTap: (value, id) {
            showDialogFunctionEditar(value ?? '', id ?? '');
          },
          onTapImage: () async {
            final response = await escolherFoto(context);
            if (response != null) {
              setState(() {
                fotoAtual = ""; // Limpa a foto atual para mostrar a nova
                fotoSelecionada = response; // para exibir na tela
                fotoBase64 = base64Encode(response); // para enviar para a API
              });

              UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
                name: usuario.name,
                role: usuario.role == 'CUSTOMER' ? true : false,
                avatar: usuario.avatar,
                email: usuario.email,
                password: '',
                taxId: usuario.taxId,
                nomeLoja: usuario.nameStore,
                endereco: usuario.endereco,
                telefone: usuario.telefone,
                alertEmail: usuario.alertEmail,
                alertPushNotification: usuario.alertPushNotification,
              );
              body = body.copyWith(avatar: fotoBase64);

              await controller.editUsuario(body, context);
              setState(() {});
            }
          },
          fotoAtual: fotoAtual,
          fotoSelecionada: fotoSelecionada,
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetCofigaracaoWeb(
        isNotificacaoAtiva: usuario.alertPushNotification,
        onChangedNotificacao: (value) async {
          UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
            name: usuario.name,
            role: usuario.role == 'CUSTOMER' ? true : false,
            avatar: "",
            email: usuario.email,
            password: '',
            taxId: usuario.taxId,
            nomeLoja: usuario.nameStore,
            endereco: usuario.endereco,
            telefone: usuario.telefone,
            alertEmail: usuario.alertEmail,
            alertPushNotification: usuario.alertPushNotification,
          );
          body = body.copyWith(alertPushNotification: value);

          await controller.editUsuario(body, context);
          final authProvider = Provider.of<AuthProvider>(
            context,
            listen: false,
          );

          setState(() {
            // Atualiza a variável local com o novo estado do provider
            usuario = authProvider.usuario!;
          });
        },
        isNotificacaoEmial: usuario.alertEmail,
        onChangedNotificacaoEmail: (value) async {
          UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
            name: usuario.name,
            role: usuario.role == 'CUSTOMER' ? true : false,
            avatar: "",
            email: usuario.email,
            password: '',
            taxId: usuario.taxId,
            nomeLoja: usuario.nameStore,
            endereco: usuario.endereco,
            telefone: usuario.telefone,
            alertEmail: usuario.alertEmail,
            alertPushNotification: usuario.alertPushNotification,
          );
          body = body.copyWith(alertEmail: value);

          await controller.editUsuario(body, context);
          final authProvider = Provider.of<AuthProvider>(
            context,
            listen: false,
          );

          setState(() {
            // Atualiza a variável local com o novo estado do provider
            usuario = authProvider.usuario!;
          });
        },
        versao: versao,
        onTap: (value, id) {
          showDialogFunctionEditar(value ?? '', id ?? '');
        },
        onTapImage: () async {
          final response = await escolherFoto(context);
          if (response != null) {
            setState(() {
              fotoAtual = ""; // Limpa a foto atual para mostrar a nova
              fotoSelecionada = response; // para exibir na tela
              fotoBase64 = base64Encode(response); // para enviar para a API
            });
            UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
              name: usuario.name,
              role: usuario.role == 'CUSTOMER' ? true : false,
              avatar: usuario.avatar,
              email: usuario.email,
              password: '',
              taxId: usuario.taxId,
              nomeLoja: usuario.nameStore,
              endereco: usuario.endereco,
              telefone: usuario.telefone,
              alertEmail: usuario.alertEmail,
              alertPushNotification: usuario.alertPushNotification,
            );
            body = body.copyWith(avatar: fotoBase64);

            await controller.editUsuario(body, context);
            setState(() {});
          }
        },
        fotoAtual: fotoAtual,
        fotoSelecionada: fotoSelecionada,
      ),
    );
  }

  void buscaVersao() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      versao = info.version;
    });
  }

  void showDialogFunctionEditar(String value, String id) async {
    campoController.text = value;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, asyncSnapshot) {
            return WidgestShowDialog(
              titleDialog: "",
              titleButton: "Salvar Alterações",
              width: 300,
              widgets: [
                SizedBox(
                  width: 300,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Informe o novo valor",
                    ),
                    controller: campoController,
                    keyboardType: TextInputType.text,
                  ),
                ),
              ],
              onConfirma: () async {
                salvarAlteracoes(id);
              },
              onPressedClose: () {
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }

  Future<void> salvarAlteracoes(String id) async {
    if (campoController.text.isEmpty) {
      showError("O campo não pode ser vazio!", _getAlignment());
      return;
    }
    UsuarioRegistroDtoRequest body = UsuarioRegistroDtoRequest(
      name: usuario.name,
      role: usuario.role == 'CUSTOMER' ? true : false,
      avatar: "",
      email: usuario.email,
      password: '',
      taxId: usuario.taxId,
      nomeLoja: usuario.nameStore,
      endereco: usuario.endereco,
      telefone: usuario.telefone,
      alertEmail: usuario.alertEmail,
      alertPushNotification: usuario.alertPushNotification,
    );
    switch (id) {
      case 'nameStore':
        body = body.copyWith(nomeLoja: campoController.text);
        break;
      case 'email':
        body = body.copyWith(email: campoController.text);
        break;
      case 'endereco':
        body = body.copyWith(endereco: campoController.text);
        break;
      case 'telefone':
        body = body.copyWith(telefone: campoController.text);
        break;
      case 'image':
        body = body.copyWith(avatar: fotoBase64);
        break;
    }

    await controller.editUsuario(body, context);
    setState(() {});
    Navigator.pop(context);
  }

  Future<Uint8List?> escolherFoto(BuildContext context) async {
    ImageSource? fonteSelecionada;

    // 1. Mostra as opções para o usuário
    await showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Câmera'),
            onTap: () {
              fonteSelecionada = ImageSource.camera;
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.image),
            title: const Text('Galeria'),
            onTap: () {
              fonteSelecionada = ImageSource.gallery;
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );

    // 2. Se o usuário fechou o modal sem escolher, retorna null
    if (fonteSelecionada == null) return null;

    // 3. Abre a câmera ou galeria baseada na escolha
    final XFile? imagem = await _picker.pickImage(
      source: fonteSelecionada!,
      imageQuality:
          80, // Dica: reduz o tamanho da imagem para não travar o upload
    );

    if (imagem != null) {
      log("Imagem selecionada: ${imagem.path}");
      return await imagem.readAsBytes();
    }

    return null;
  }
}
