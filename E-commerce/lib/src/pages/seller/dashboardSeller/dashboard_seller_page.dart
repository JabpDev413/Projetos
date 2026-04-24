import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/widget_seller_android.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/widget_seller_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DashboardSellerPage extends StatefulWidget {
  const DashboardSellerPage({super.key});

  @override
  State<DashboardSellerPage> createState() => _DashboardSellerPageState();
}

class _DashboardSellerPageState extends State<DashboardSellerPage> {
  @override
  Widget build(BuildContext context) {
    return _buildPlatformLoading();
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return SingleChildScrollView(child: WidgetSellerWeb());
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(child: WidgetSellerAndroid());
  }
}
