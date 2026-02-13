import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/src/models/usuario_model.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_controller.dart';
import 'package:servicespro/src/providers/auth_provider.dart';
import 'package:servicespro/src/widgets/custom_button.dart';
import 'package:servicespro/src/widgets/custom_text_field.dart';

class ClientPerfilScreen extends StatefulWidget {
  const ClientPerfilScreen({super.key});

  @override
  State<ClientPerfilScreen> createState() => _ClientPerfilScreenState();
}

class _ClientPerfilScreenState
    extends BaseState<ClientPerfilScreen, ClientPerfilController> {
  bool isEdit = false;
  UsuarioModel usuarioModel = UsuarioModel();
  File? fotoSelecionada;
  String? fotoBase64; //! foto para enviar
  final ImagePicker _picker = ImagePicker();

  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final telefoneController = TextEditingController();
  final endereoController = TextEditingController();

  final nomeFocus = FocusNode();
  final emailFocus = FocusNode();
  final telefoneFocus = FocusNode();
  final enderecoFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        usuarioModel = arguments['usuarioModel'];
        nomeController.text = usuarioModel.nome ?? "";
        emailController.text = usuarioModel.email ?? "";
        telefoneController.text = usuarioModel.telefone ?? "";
        endereoController.text = usuarioModel.endereco ?? "";
      });
    });
  }

  @override
  void dispose() {
    nomeController.dispose();
    emailController.dispose();
    telefoneController.dispose();
    endereoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('Meus Dados')),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),
              Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: ColorsConstants.secundaryColor,
                    maxRadius: 60,
                    backgroundImage: fotoSelecionada != null
                        ? FileImage(fotoSelecionada!)
                        : NetworkImage(
                            usuarioModel.foto!,
                            headers: {
                              "Authorization":
                                  "Bearer ${Provider.of<AuthProvider>(context, listen: false).token}",
                            },
                          ),
                    // child: fotoSelecionada == null
                    //     ? Image.network(
                    //         usuarioModel.foto ?? "",
                    //         width: 80,
                    //         height: 80,
                    //       )
                    //     : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        escolherImagem(context);
                      },
                      child: CircleAvatar(
                        backgroundColor: ColorsConstants.azulColor,
                        radius: 18,
                        child: Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              CustomTextField(
                isDark: isDark,
                label: "Nome",
                textAlign: TextAlign.left,
                prefixIcon: Icon(Icons.person_outline_sharp),
                enabled: isEdit,
                controller: nomeController,
                focusNode: nomeFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                onSubmitted: (value) {
                  if (nomeController.text.isNotEmpty) {
                    emailFocus.requestFocus();
                  } else {
                    nomeFocus.requestFocus();
                  }
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                isDark: isDark,
                label: "E-mail",
                textAlign: TextAlign.left,
                prefixIcon: Icon(Icons.email_outlined),
                enabled: isEdit,
                controller: emailController,
                focusNode: emailFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                onSubmitted: (value) {
                  if (emailController.text.isNotEmpty) {
                    telefoneFocus.requestFocus();
                  } else {
                    emailFocus.requestFocus();
                  }
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                isDark: isDark,
                label: "Telefone",
                textAlign: TextAlign.left,
                prefixIcon: Icon(Icons.phone_android_rounded),
                enabled: isEdit,
                controller: telefoneController,
                focusNode: telefoneFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                onSubmitted: (value) {
                  if (telefoneController.text.isNotEmpty) {
                    enderecoFocus.requestFocus();
                  } else {
                    telefoneFocus.requestFocus();
                  }
                },
              ),
              const SizedBox(height: 14),
              CustomTextField(
                isDark: isDark,
                label: "Endereço",
                textAlign: TextAlign.left,
                prefixIcon: Icon(Icons.location_on_outlined),
                enabled: isEdit,
                controller: endereoController,
                focusNode: enderecoFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.text,
                onSubmitted: (value) async {
                  if (endereoController.text.isNotEmpty) {
                    enderecoFocus.unfocus();
                    await controller.salvarDadosEditados(
                      nomeController.text,
                      emailController.text,
                      telefoneController.text,
                      endereoController.text,
                      fotoBase64 ?? "",
                    );
                    setState(() {
                      isEdit = false;
                    });
                  } else {
                    enderecoFocus.requestFocus();
                  }
                },
              ),
              const SizedBox(height: 100),
              Visibility(
                visible: !isEdit,
                child: CircleAvatar(
                  radius: 30,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        isEdit = true;
                      });
                    },
                    icon: Icon(Icons.edit),
                  ),
                ),
              ),

              Visibility(
                visible: isEdit,
                child: CustomButton(
                  label: "Salvar alterações",
                  onPressed: () {
                    setState(() {
                      isEdit = false;
                    });
                  },
                  width: context.percentWidth(0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> escolherImagem(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(
                  Icons.photo_library,
                  color: ColorsConstants.primaryColor,
                ),
                title: Text(
                  'Galeria',
                  style: context.cusotomFontes.extraLight.copyWith(
                    color: ColorsConstants.primaryColor,
                    fontSize: 14,
                  ),
                ),
                onTap: () async {
                  final XFile? imagem = await _picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (imagem != null) {
                    final file = File(imagem.path);
                    final bytes = await file.readAsBytes();
                    setState(() {
                      fotoSelecionada = file; // para exibir na tela
                      fotoBase64 = base64Encode(
                        bytes,
                      ); // para enviar para a API
                    });
                  }
                  // ignore: use_build_context_synchronously
                  Navigator.of(context).pop();
                },
              ),

              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: Text(
                  'Câmera',
                  style: context.cusotomFontes.extraLight.copyWith(
                    color: ColorsConstants.primaryColor,
                    fontSize: 14,
                  ),
                ),
                onTap: () async {
                  final XFile? imagem = await _picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (imagem != null) {
                    final file = File(imagem.path);
                    final bytes = await file.readAsBytes();
                    setState(() {
                      fotoSelecionada = file;
                      fotoBase64 = base64Encode(bytes);
                    });
                  }
                  // ignore: use_build_context_synchronously
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
