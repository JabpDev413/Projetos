import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/src/models/pagamento_model.dart';
import 'package:nahora/app/src/models/sacola_model.dart';
import 'package:nahora/app/src/page/pagamento/pagamento_controller.dart';
import 'package:nahora/app/src/page/pagamento/pagamento_state.dart';

class PagamentoPage extends StatefulWidget {
  const PagamentoPage({super.key});

  @override
  State<PagamentoPage> createState() => _PagamentoPageState();
}

class _PagamentoPageState
    extends BaseState<PagamentoPage, PagamentoController> {
  List<SacolaModel> sacola = [];
  double total = 0.0;
  List<PagamentoModel> metodosPagamento = [];

  @override
  void onReady() async {
    super.onReady();
    final response = await controller.listarMetodosPagamento();
    setState(() {
      metodosPagamento = response;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        sacola = arguments['sacola'];
        total = arguments['valorTotal'];
      });

      controller.setSacola(sacola);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento')),
      body: BlocConsumer<PagamentoController, PagamentoState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            success: () => showSuccess('SUCESSO'),
            // atualizaSacola: hideLoader,
            // removerProduto: hideLoader,
            failure: () {
              showError(state.errorMessage ?? 'INTERNAL_ERROR');
              hideLoader();
            },
          );
        },
        builder: (context, state) {
          return Container();
        },
      ),
    );
  }
}
