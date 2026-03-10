import 'package:flutter/material.dart';
import 'package:flutter_awesome_select/flutter_awesome_select.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/core/ui/theme/theme_sistema.dart';
import 'package:nahora/app/src/client/models/pagamento_model.dart';

class MetodosPagamentoField extends StatelessWidget {
  final String title;
  final List<PagamentoModel> paymentTypes;
  final ValueChanged<int> valueChanged;
  final bool valid;
  final String valueSelect;
  const MetodosPagamentoField({
    super.key,
    required this.title,
    required this.paymentTypes,
    required this.valueChanged,
    required this.valid,
    required this.valueSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.cusotomFontes.textRegular.copyWith(
            fontSize: 16,
            color: ThemeSistema().temaSistema(context)
                ? ColorsConstants.cardColor
                : ColorsConstants.focusColor,
          ),
        ),
        const SizedBox(height: 14),
        SmartSelect<String>.single(
          title: '',
          selectedValue: valueSelect,
          modalType: S2ModalType.bottomSheet,
          onChange: (select) {
            valueChanged(int.parse(select.value));
          },
          tileBuilder: (context, state) {
            return InkWell(
              onTap: state.showModal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    width: context.percentWidth(1),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.cardColor
                            : ColorsConstants.focusColor,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          state.selected.title ?? '',
                          style: context.cusotomFontes.textRegular,
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: ThemeSistema().temaSistema(context)
                              ? ColorsConstants.cardColor
                              : ColorsConstants.focusColor,
                        ),
                      ],
                    ),
                  ),
                  Visibility(
                    visible: !valid,
                    child: const Divider(color: Colors.red),
                  ),
                  Visibility(
                    visible: !valid,
                    child: Text(
                      'Selecione uma forma de pagamento',
                      style: context.cusotomFontes.textRegular.copyWith(
                        fontSize: 13,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          choiceItems: S2Choice.listFrom<String, Map<String, String?>>(
            source: paymentTypes
                .map((p) => {'value': p.id.toString(), 'title': p.metodo})
                .toList(),
            title: (index, item) => item['title'] ?? '',
            value: (index, item) => item['value'] ?? '',
            group: (index, item) => 'Selecione uma forma de pagamento',
          ),
          choiceType: S2ChoiceType.radios,
          choiceGrouped: true,
          modalFilter: false, //filtro
          placeholder: '',
        ),
      ],
    );
  }
}
