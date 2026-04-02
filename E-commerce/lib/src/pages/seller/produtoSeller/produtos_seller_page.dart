import 'package:ecommerce/src/pages/seller/produtoSeller/widgets/widget_produto_seller_mobile.dart';
import 'package:ecommerce/src/pages/seller/produtoSeller/widgets/widget_produto_seller_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ProdutosSellerPage extends StatefulWidget {
  const ProdutosSellerPage({super.key});

  @override
  State<ProdutosSellerPage> createState() => _ProdutosSellerPageState();
}

class _ProdutosSellerPageState extends State<ProdutosSellerPage> {
  int selectedFiltro = 1;
  List<Map<String, dynamic>> lista = [
    {
      "foto": "Foto",
      "nome": "Camiseta Premium",
      "preco": "R\$ 89,90",
      "status": "Ativo",
      "avaliacao": 4.0,
      "vendas": 128,
      "estoque": 45,
    },
    {
      "foto": "Foto",
      "nome": "Calça Jeans Slim",
      "preco": "R\$ 199,90",
      "status": "Ativo",
      "avaliacao": 3.8,
      "vendas": 87,
      "estoque": 12,
    },
    {
      "foto": "Foto",
      "nome": "Tenis Esportivo",
      "preco": "R\$ 349,90",
      "status": "Baixo Estoque",
      "avaliacao": 4.0,
      "vendas": 128,
      "estoque": 3,
    },
    {
      "foto": "Foto",
      "nome": "Camiseta Premium",
      "preco": "R\$ 89,90",
      "status": "Esgotado",
      "avaliacao": 4.0,
      "vendas": 128,
      "estoque": 0,
    },
    {
      "foto": "Foto",
      "nome": "Camiseta Premium",
      "preco": "R\$ 89,90",
      "status": "Ativo",
      "avaliacao": 4.0,
      "vendas": 128,
      "estoque": 25,
    },
    {
      "foto": "Foto",
      "nome": "Camiseta Premium",
      "preco": "R\$ 89,90",
      "status": "Ativo",
      "avaliacao": 4.0,
      "vendas": 128,
      "estoque": 120,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return _buildPlatformLoading();
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return WidgetProdutoSellerWeb(
        selectedFiltro: selectedFiltro,
        onTapTodos: () => onTapFiltro(1),
        onTapAtivos: () => onTapFiltro(2),
        onTapBaixoEstoque: () => onTapFiltro(3),
        onTapEsgotados: () => onTapFiltro(4),
        lista: lista,
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetProdutoSellerMobile(
      selectedFiltro: selectedFiltro,
      onTapTodos: () => onTapFiltro(1),
      onTapAtivos: () => onTapFiltro(2),
      onTapBaixoEstoque: () => onTapFiltro(3),
      onTapEsgotados: () => onTapFiltro(4),
      lista: lista,
    );
  }

  void onTapFiltro(int filtro) {
    setState(() {
      selectedFiltro = filtro;
    });
  }
}
