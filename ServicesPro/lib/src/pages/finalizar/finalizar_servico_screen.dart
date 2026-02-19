import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/custom_colors.dart';
import 'package:servicespro/core/ui/style/fontes_letras.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/core/ui/widgets/escolher_foto.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_controller.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_state.dart';
import 'package:servicespro/src/pages/finalizar/models/finalizar_servico_model.dart';
import 'package:servicespro/src/providers/auth_provider.dart';
import 'package:servicespro/src/widgets/client/finalizar_servico/adiiconar_foto_finalizar_servico.dart';
import 'package:servicespro/src/widgets/client/finalizar_servico/avaliacao_client_employee.dart';
import 'package:servicespro/src/widgets/custom_button.dart';

class FinalizarServicoScreen extends StatefulWidget {
  const FinalizarServicoScreen({super.key});

  @override
  State<FinalizarServicoScreen> createState() => _FinalizarServicoScreenState();
}

class _FinalizarServicoScreenState
    extends BaseState<FinalizarServicoScreen, FinalizarServicoController> {
  String userType = "";
  int idPedido = 0;
  int avaliacaoClientEmplo = 0;
  final observacoesController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  final List<String?> fotosLista = List.generate(4, (_) => null);
  final List<File?> fotos = List.generate(4, (_) => null);
  final FormData formData = FormData();
  final String base64 = '';

  Future<void> _pickImage(int index, ImageSource source) async {
    final XFile? file = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (file != null) {
      final image = File(file.path);
      final bytes = await image.readAsBytes();
      setState(() {
        fotos[index] = File(file.path);
        fotosLista[index] = base64Encode(bytes);
      });
    }
  }

  void _onAddPhoto(int index) {
    EscolherFoto().showPhotoSourceSheet(
      context,
      onCamera: () {
        Navigator.pop(context);
        _pickImage(index, ImageSource.camera);
      },
      onGallery: () {
        Navigator.pop(context);
        _pickImage(index, ImageSource.gallery);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;

      setState(() {
        idPedido = arguments['idPedido'];
        userType =
            Provider.of<AuthProvider>(
              context,
              listen: false,
            ).usuarioModel.tipoUsuario ??
            "";
      });
    });
  }

  @override
  void dispose() {
    observacoesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finalizar Serviço'),
        backgroundColor: Colors.transparent,
      ),
      body: BlocConsumer<FinalizarServicoController, FinalizarServicoState>(
        listener: (context, state) async {
          switch (state) {
            case FinalizarServicoLoading():
              showLoader();
              break;
            case FinalizarServicoLoaded():
              hideLoader();
              break;

            case FinalizarServicoFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Problemas de conexão',
              );
              break;

            case FinalizarServicoSuccess():
              hideLoader();
              showSuccess('Sucesso');
              Navigator.of(context).pushNamedAndRemoveUntil(
                Rotas.clientHistoricoServico,
                (route) => false,
              );
              break;

            case FinalizarServicoInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(15.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Fotos do Trabalho",
                    style: context.cusotomFontes.black.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: 14),
                  Text("Adicione fotos do serviço realizado(não obrigatorio)"),
                  const SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1,
                        ),

                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return AdiiconarFotoFinalizarServico(
                        isDark: isDark,
                        image: fotos[index],
                        onTap: () => _onAddPhoto(index),
                      );
                    },
                  ),
                  const SizedBox(height: 14),
                  Text(
                    userType != "cliente"
                        ? "Observações para o Cliente"
                        : "Informações para o Prestador",
                    style: context.cusotomFontes.bold.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: context.percentWidth(1),
                    height: 200,

                    decoration: BoxDecoration(
                      color: isDark
                          ? Theme.of(context).colorScheme.surface
                          : ColorsConstants.primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.only(left: 10),
                    child: TextField(
                      maxLines: null, // permite infinitas linhas
                      minLines: 7, // começa com 3 linhas
                      keyboardType: TextInputType.multiline,
                      textAlignVertical:
                          TextAlignVertical.top, // melhor para multiline
                      cursorHeight: 18,
                      decoration: const InputDecoration(
                        hintText:
                            'Sugestões ou elogios sobre o troto e o trabalho realizado pelo prestador.',
                        border: InputBorder.none,
                      ),
                      controller: observacoesController,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    userType != "cliente"
                        ? "Avaliação do Cliente"
                        : "Avaliação do Prestador",
                    style: context.cusotomFontes.bold.copyWith(fontSize: 18),
                  ),
                  AvaliacaoClientEmployee(
                    rating: avaliacaoClientEmplo,
                    onRatingChanged: (value) {
                      setState(() {
                        avaliacaoClientEmplo = value;
                      });
                    },
                    activeColor: ServiceColors.reformaConstrucao,
                    inactiveColor: ServiceColors.servicosAdministrativos,
                    size: 40,
                  ),
                  const SizedBox(height: 14),
                  CustomButton(
                    label: "Finalizar",
                    width: context.percentWidth(1),
                    style: context.cusotomFontes.bold.copyWith(
                      color: ColorsConstants.primaryColor,
                    ),
                    onPressed: () async {
                      await finalizar();
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> finalizar() async {
    FinalizarServicoModel finalizarServicoModel = FinalizarServicoModel(
      avaliacao: avaliacaoClientEmplo,
      idPedido: idPedido,
      obervacao: observacoesController.text,
      file: fotosLista,
    );
    await controller.finalizar(finalizarServicoModel);
  }
}
