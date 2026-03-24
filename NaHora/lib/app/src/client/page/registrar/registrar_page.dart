// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_controller.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_state.dart';
import 'package:nahora/app/src/enuns/tipo_usuario.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class RegistrarPage extends StatefulWidget {
  const RegistrarPage({super.key});

  @override
  State<RegistrarPage> createState() => _RegistrarPageState();
}

class _RegistrarPageState
    extends BaseState<RegistrarPage, RegistrarController> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final senhaConfirmacaoController = TextEditingController();
  final nomeController = TextEditingController();
  final enderecoController = TextEditingController();
  final telefoneController = TextEditingController();
  final coordenadasController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final emailFocus = FocusNode();
  final senhaFocus = FocusNode();
  final senhaConfirmacaoFocus = FocusNode();
  final nomeFocus = FocusNode();
  final enderecoFocus = FocusNode();
  final telefoneFocus = FocusNode();
  bool passwordVissibility = false;
  bool passwordConfirmacaoVissibility = false;
  bool whatssap = false;
  bool tipoUsuario = true;

  List<SacolaModel> sacola = [];
  double valorTotal = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        sacola = arguments['sacola'];
        valorTotal = arguments['valorTotal'];
      });

      controller.setSacola(sacola);
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    nomeController.dispose();
    enderecoController.dispose();
    telefoneController.dispose();
    senhaConfirmacaoController.dispose();
    coordenadasController.dispose();
    emailFocus.dispose();
    senhaFocus.dispose();
    nomeFocus.dispose();
    enderecoFocus.dispose();
    telefoneFocus.dispose();
    senhaConfirmacaoFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RegistrarController, RegistrarState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            atualizaSacola: hideLoader,
            success: hideLoader,
            // removerProduto: hideLoader,
            failure: () {
              showError(state.errorMessage ?? 'INTERNAL_ERROR');
              hideLoader();
            },
          );
        },
        builder: (context, state) {
          return Align(
            alignment: Alignment.center,
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: ColorsConstants.black.withOpacity(0.9),
              ),
              width: 300,
              height: 600,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        ImageConstants.burger,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Registrar',
                        style: context.cusotomFontes.textExtraBold.copyWith(
                          fontSize: 18,
                          color: ColorsConstants.primaryColor,
                        ),
                      ),
                      SizedBox(height: 20),
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: TextFormField(
                                controller: nomeController,
                                focusNode: nomeFocus,

                                keyboardType: TextInputType.text,

                                decoration: InputDecoration(
                                  errorStyle: TextStyle(height: 1),
                                  helperText: " ",
                                  isDense: true,
                                  labelText: 'Nome',
                                  labelStyle: context.cusotomFontes.textRegular
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.appBarMeatColor,
                                    ),
                                  ),
                                ),
                                cursorHeight: 18,
                                cursorColor: ColorsConstants.primaryColor,
                                style: context.cusotomFontes.textBold.copyWith(
                                  color: ColorsConstants.primaryColor,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Campo obrigatório';
                                  }

                                  return null;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(emailFocus);
                                },
                              ),
                            ),
                            // SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: TextFormField(
                                controller: emailController,
                                focusNode: emailFocus,

                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(height: 1),
                                  helperText: " ",
                                  isDense: true,
                                  labelText: 'Email',
                                  labelStyle: context.cusotomFontes.textRegular
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.appBarMeatColor,
                                    ),
                                  ),
                                ),
                                cursorHeight: 18,
                                cursorColor: ColorsConstants.primaryColor,
                                style: context.cusotomFontes.textBold.copyWith(
                                  color: ColorsConstants.primaryColor,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Campo obrigatório';
                                  }
                                  if (!RegExp(
                                    r'^[\w-]+@([\w-]+\.)+[\w-]{2,4}$',
                                  ).hasMatch(value)) {
                                    return 'Digite um email válido';
                                  }
                                  return null;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(telefoneFocus);
                                },
                              ),
                            ),
                            // SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: TextFormField(
                                controller: telefoneController,
                                focusNode: telefoneFocus,

                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(height: 1),
                                  helperText: " ",
                                  isDense: true,
                                  labelText: 'Telefone',
                                  labelStyle: context.cusotomFontes.textRegular
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.appBarMeatColor,
                                    ),
                                  ),
                                  suffixIcon: Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() => whatssap = !whatssap);
                                      },
                                      child: Container(
                                        width: 50,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          color: !whatssap
                                              ? Colors.green
                                              : Colors.grey,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          !whatssap ? "Whatsapp" : "OFF",
                                          style: const TextStyle(
                                            fontSize: 8,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                cursorHeight: 18,
                                cursorColor: ColorsConstants.primaryColor,
                                style: context.cusotomFontes.textBold.copyWith(
                                  color: ColorsConstants.primaryColor,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Campo obrigatório';
                                  }

                                  return null;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(enderecoFocus);
                                },
                              ),
                            ),
                            // SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: TextFormField(
                                controller: enderecoController,
                                focusNode: enderecoFocus,

                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(height: 1),
                                  helperText: " ",
                                  isDense: true,
                                  labelText: 'Endereço',
                                  labelStyle: context.cusotomFontes.textRegular
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.appBarMeatColor,
                                    ),
                                  ),
                                  suffixIcon: Icon(
                                    Icons.location_on,
                                    color: ColorsConstants.primaryColor,
                                  ),
                                ),
                                cursorHeight: 18,
                                cursorColor: ColorsConstants.primaryColor,
                                style: context.cusotomFontes.textBold.copyWith(
                                  color: ColorsConstants.primaryColor,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Campo obrigatório';
                                  }

                                  return null;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(senhaFocus);
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 16,
                                right: 16,
                              ),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () async {
                                    try {
                                      await pegarLocalizacao(
                                        enderecoController: enderecoController,
                                        coordenadasController:
                                            coordenadasController,
                                      );
                                      if (emailController.text.isEmpty) {
                                        setState(() {
                                          enderecoController.text =
                                              coordenadasController.text;
                                        });
                                      }
                                    } catch (e) {
                                      log("Erro ao obter localização: $e");
                                    }
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        color: ColorsConstants.primaryColor,
                                      ),
                                      Text(
                                        'Localização Atual',
                                        style: context.cusotomFontes.textRegular
                                            .copyWith(
                                              color:
                                                  ColorsConstants.primaryColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 1),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: TextFormField(
                                controller: senhaController,
                                focusNode: senhaFocus,
                                obscureText: !passwordVissibility,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(height: 1),
                                  helperText: " ",
                                  isDense: true,
                                  labelText: 'Senha',
                                  labelStyle: context.cusotomFontes.textRegular
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.appBarMeatColor,
                                    ),
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        passwordVissibility =
                                            !passwordVissibility;
                                      });
                                    },
                                    icon: Icon(
                                      passwordVissibility
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                ),
                                cursorHeight: 18,
                                cursorColor: ColorsConstants.primaryColor,
                                style: context.cusotomFontes.textBold.copyWith(
                                  color: ColorsConstants.primaryColor,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Campo obrigatório';
                                  }
                                  if (value.length < 6) {
                                    return 'A senha deve conter no mínimo 6 caracteres';
                                  }
                                  return null;
                                },
                                onFieldSubmitted: (_) {
                                  FocusScope.of(
                                    context,
                                  ).requestFocus(senhaConfirmacaoFocus);
                                },
                              ),
                            ),
                            // SizedBox(height: 20),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: TextFormField(
                                controller: senhaConfirmacaoController,
                                focusNode: senhaConfirmacaoFocus,
                                obscureText: !passwordConfirmacaoVissibility,
                                decoration: InputDecoration(
                                  errorStyle: TextStyle(height: 1),
                                  helperText: " ",
                                  isDense: true,
                                  labelText: 'Confirma Senha',
                                  labelStyle: context.cusotomFontes.textRegular
                                      .copyWith(
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  disabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: ColorsConstants.appBarMeatColor,
                                    ),
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        passwordConfirmacaoVissibility =
                                            !passwordConfirmacaoVissibility;
                                      });
                                    },
                                    icon: Icon(
                                      passwordConfirmacaoVissibility
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                      color: ColorsConstants.primaryColor,
                                    ),
                                  ),
                                ),
                                cursorHeight: 18,
                                cursorColor: ColorsConstants.primaryColor,
                                style: context.cusotomFontes.textBold.copyWith(
                                  color: ColorsConstants.primaryColor,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Campo obrigatório';
                                  }
                                  if (value.length < 6) {
                                    return 'A senha deve conter no mínimo 6 caracteres';
                                  }
                                  if (value != senhaController.text) {
                                    return 'As senhas não coincidem';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            SizedBox(
                              width: 250,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    "Entregador",
                                    style: context.cusotomFontes.textBold
                                        .copyWith(
                                          color: !tipoUsuario
                                              ? ColorsConstants.laranja
                                              : ColorsConstants.primaryColor,
                                        ),
                                  ),
                                  Visibility(
                                    visible: !tipoUsuario,
                                    child: FaIcon(
                                      FontAwesomeIcons.arrowLeft,
                                      size: 15,
                                      color: !tipoUsuario
                                          ? ColorsConstants.laranja
                                          : ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  Transform.scale(
                                    scale: 0.8,
                                    child: Switch(
                                      // activeColor: ColorsConstants.laranja,
                                      activeThumbColor: ColorsConstants.black,
                                      activeTrackColor: ColorsConstants.laranja,
                                      value: tipoUsuario,
                                      onChanged: (value) {
                                        setState(() {
                                          tipoUsuario = value;
                                        });
                                      },
                                    ),
                                  ),
                                  Visibility(
                                    visible: tipoUsuario,
                                    child: FaIcon(
                                      FontAwesomeIcons.arrowRight,
                                      size: 15,
                                      color: tipoUsuario
                                          ? ColorsConstants.laranja
                                          : ColorsConstants.primaryColor,
                                    ),
                                  ),
                                  Text(
                                    "Cliente",
                                    style: context.cusotomFontes.textBold
                                        .copyWith(
                                          color: tipoUsuario
                                              ? ColorsConstants.laranja
                                              : ColorsConstants.primaryColor,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 30),
                            SizedBox(
                              width: 250,
                              height: 50,
                              child: ElevatedButton(
                                style: ButtonStyle(
                                  padding: WidgetStateProperty.all(
                                    EdgeInsets.zero,
                                  ),
                                  backgroundColor: WidgetStateProperty.all(
                                    ColorsConstants.laranja.withOpacity(0.8),
                                  ),
                                ),
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    registrar();
                                  }
                                },
                                child: Text(
                                  'Salvar',
                                  style: context.cusotomFontes.textExtraBold
                                      .copyWith(
                                        fontSize: 16,
                                        color: ColorsConstants.primaryColor,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> pegarLocalizacao({
    required TextEditingController enderecoController,
    required TextEditingController coordenadasController,
  }) async {
    try {
      // pega posição
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      final lat = pos.latitude;
      final lon = pos.longitude;

      // salva coordenadas
      coordenadasController.text = "$lat,$lon";

      // chama API reversa
      final dio = Dio();

      final response = await dio.get(
        "https://nominatim.openstreetmap.org/reverse",
        queryParameters: {"format": "json", "lat": lat, "lon": lon},
        options: Options(
          headers: {
            "User-Agent": "app_delivery_flutter",
            "Accept": "application/json",
          },
        ),
      );

      final data = response.data;
      final endereco = data["display_name"] ?? "Endereço não encontrado";

      enderecoController.text = endereco;
    } catch (e) {
      debugPrint("Erro ao obter localização: $e");
    }
  }

  Future<void> registrar() async {
    UsuarioModel usuario = UsuarioModel(
      nome: nomeController.text,
      email: emailController.text,
      telefone: telefoneController.text,
      endereco: enderecoController.text.isEmpty
          ? "teste"
          : enderecoController.text,
      coordenadas: coordenadasController.text.isEmpty
          ? "0,0"
          : coordenadasController.text,
      senha: senhaController.text.trim(),
      whatsapp: whatssap,
      tipoUsuario: tipoUsuario ? TipoUsuario.CLIENTE : TipoUsuario.ENTREGADOR,
    );
    final response = await controller.registrar(usuario);
    if (response.isNotEmpty) {
      UsuarioModel usuarioModel = UsuarioModel(
        id: response['id'],
        nome: response['nome'],
        endereco: response['endereco'],
        email: response['email'],
      );
      String token = response['token'];
      await Provider.of<AuthProvider>(
        context,
        listen: false,
      ).salvarToken(token, usuarioModel);
      if (Provider.of<AuthProvider>(context, listen: false).isAuth) {
        if (Provider.of<AuthProvider>(context, listen: false).usuarioLogado ==
            "CLIENTE") {
          Navigator.of(context).pushNamedAndRemoveUntil(
            Rotas.home,
            (route) => false,
            arguments: {'sacola': sacola, 'valorTotal': valorTotal},
          );
        } else {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(Rotas.entregadorHome, (route) => false);
        }
      }
    } else {
      showError('Falha ao autenticar usuário');
      return;
    }
  }
}
