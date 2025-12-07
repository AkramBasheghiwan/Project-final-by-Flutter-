import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/core/utils/main_navigation.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/product_detail_view_body.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ECommerceApp());
}

class ECommerceApp extends StatelessWidget {
  const ECommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: AppStrings.appTitle,
      theme: ThemeData(primaryColor: AppColors.primaryColor),
      routes: {
        '/': (context) => const MainNavigation(),
        ProductDetailViewBody.routeName: (context) =>
            const ProductDetailViewBody(),
      },
    );
  }
}
