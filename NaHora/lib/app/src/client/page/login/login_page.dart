import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/custom_images.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/theme/theme_sistema.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/client/page/login/login_controller.dart';
import 'package:nahora/app/src/client/page/login/login_state.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends BaseState<LoginPage, LoginController> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final emailFocus = FocusNode();
  final senhaFocus = FocusNode();
  bool passwordVissibility = false;

  @override
  void dispose() {
    emailController.dispose();
    senhaController.dispose();
    emailFocus.dispose();
    senhaFocus.dispose();
    super.dispose();
  }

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
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginController, LoginState>(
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
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: ColorsConstants.cardColor,
                      ),
                      width: 300,
                      height: 500,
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
                            'Faça seu login',
                            style: context.cusotomFontes.textExtraBold.copyWith(
                              fontSize: 18,
                              color: ColorsConstants.letrasColor,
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
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: TextFormField(
                                      controller: emailController,
                                      focusNode: emailFocus,

                                      keyboardType: TextInputType.emailAddress,
                                      decoration: InputDecoration(
                                        labelText: 'Email',
                                        labelStyle: context
                                            .cusotomFontes
                                            .textRegular
                                            .copyWith(
                                              color:
                                                  ThemeSistema().temaSistema(
                                                    context,
                                                  )
                                                  ? ColorsConstants.letrasColor
                                                  : ColorsConstants
                                                        .primaryColor,
                                            ),
                                        fillColor:
                                            ThemeSistema().temaSistema(context)
                                            ? ColorsConstants.primaryColor
                                            : ColorsConstants.letrasColor,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        disabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color:
                                                ColorsConstants.appBarMeatColor,
                                          ),
                                        ),
                                      ),
                                      cursorHeight: 18,
                                      cursorColor: ColorsConstants.letrasColor,
                                      style: context.cusotomFontes.textBold
                                          .copyWith(
                                            color: ColorsConstants.letrasColor,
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
                                    ),
                                  ),
                                ),
                                SizedBox(height: 20),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: TextFormField(
                                      controller: senhaController,
                                      focusNode: senhaFocus,
                                      obscureText: !passwordVissibility,
                                      decoration: InputDecoration(
                                        labelText: 'Senha',
                                        labelStyle: context
                                            .cusotomFontes
                                            .textRegular
                                            .copyWith(
                                              color:
                                                  ThemeSistema().temaSistema(
                                                    context,
                                                  )
                                                  ? ColorsConstants.letrasColor
                                                  : ColorsConstants
                                                        .primaryColor,
                                            ),
                                        fillColor:
                                            ThemeSistema().temaSistema(context)
                                            ? ColorsConstants.primaryColor
                                            : ColorsConstants.letrasColor,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        disabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          borderSide: BorderSide(
                                            color:
                                                ColorsConstants.appBarMeatColor,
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
                                            color: ColorsConstants.letrasColor,
                                          ),
                                        ),
                                      ),
                                      cursorHeight: 18,
                                      cursorColor: ColorsConstants.letrasColor,
                                      style: context.cusotomFontes.textBold
                                          .copyWith(
                                            color: ColorsConstants.letrasColor,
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
                                    ),
                                  ),
                                ),
                                SizedBox(height: 30),
                                SizedBox(
                                  width: 200,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      if (formKey.currentState!.validate()) {
                                        await login();
                                        // final response = await controller.login(
                                        //   emailController.text,
                                        //   senhaController.text,
                                        // );

                                        // if (response.isNotEmpty) {
                                        //   UsuarioModel usuarioModel =
                                        //       UsuarioModel(
                                        //         id: response['id'],
                                        //         nome: response['nome'],
                                        //         endereco: response['endereco'],
                                        //         email: response['email'],
                                        //       );
                                        //   String token = response['token'];
                                        //   if (!mounted) return;
                                        //   Provider.of<AuthProvider>(
                                        //     // ignore: use_build_context_synchronously
                                        //     context,
                                        //     listen: false,
                                        //   ).salvarToken(token, usuarioModel);
                                        //   if (Provider.of<AuthProvider>(
                                        //     // ignore: use_build_context_synchronously
                                        //     context,
                                        //     listen: false,
                                        //   ).isAuth) {
                                        //     Navigator.of(
                                        //       // ignore: use_build_context_synchronously
                                        //       context,
                                        //     ).pushNamedAndRemoveUntil(
                                        //       Rotas.home,
                                        //       (route) => false,
                                        //       arguments: {
                                        //         'sacola': state.sacola ?? [],
                                        //         'valorTotal': valorTotal,
                                        //       },
                                        //     );
                                        //   } else {
                                        //     showError(
                                        //       'Falha ao autenticar usuário',
                                        //     );
                                        //   }
                                        // } else {
                                        //   showError(
                                        //     'Falha ao autenticar usuário',
                                        //   );
                                        //   return;
                                        // }
                                      }
                                    },
                                    child: Text(
                                      'Entrar',
                                      style: context.cusotomFontes.textExtraBold
                                          .copyWith(
                                            fontSize: 16,
                                            color: ColorsConstants.letrasColor,
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Não tem uma conta?',
                                style: context.cusotomFontes.textRegular
                                    .copyWith(
                                      color: ColorsConstants.letrasColor,
                                    ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pushNamed(
                                    Rotas.register,
                                    arguments: {
                                      'sacola': sacola,
                                      'valorTotal': valorTotal,
                                    },
                                  );
                                },
                                child: Text(
                                  'Cadastre-se',
                                  style: context.cusotomFontes.textExtraBold
                                      .copyWith(
                                        fontSize: 16,
                                        color: ColorsConstants.secundaryColor,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> login() async {
    if (emailController.text.isEmpty) {
      showError("E-mail obrigatorio");
      emailFocus.requestFocus();
      return;
    }
    if (senhaController.text.isEmpty) {
      showError("Senha obrigatoria");
      senhaFocus.requestFocus();
      return;
    }

    final response = await controller.login(
      emailController.text,
      senhaController.text,
    );

    if (response != null && response.isNotEmpty) {
      UsuarioModel usuarioModel = UsuarioModel(
        id: response['id'],
        nome: response['nome'],
        endereco: response['endereco'],
        email: response['email'],
      );
      String token = response['token'];

      if (!mounted) return;

      final admProvider = Provider.of<AuthProvider>(context, listen: false);
      await admProvider.salvarToken(token, usuarioModel);

      if (admProvider.isAuth) {
        // O segredo: Use o Navigator após garantir que o contexto está estável
        // Se o erro persistir, use o 'SchedulerBinding' ou um Future.microtask
        Future.microtask(() {
          if (!mounted) return;
          Navigator.of(
            // ignore: use_build_context_synchronously
            context,
          ).pushNamedAndRemoveUntil(
            Rotas.home,
            (route) => false,
            arguments: {
              'sacola': controller.state.sacola ?? [],
              'valorTotal': valorTotal,
            },
          );
        });
      } else {
        showError('Falha ao autenticar usuário');
      }
    } else {
      showError('Falha ao autenticar usuário');
    }
  }
}
