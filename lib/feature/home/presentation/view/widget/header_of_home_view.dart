import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/custom_secondry_botton.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_fonts.dart';
import '../../../../../core/utils/app_strings.dart';

class HeaderOfHomeView extends StatelessWidget {
  const HeaderOfHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.welcomeMessage,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.f_Pacifico,
              ),
            ),
            Text(
              AppStrings.readyToOrder,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.f_Pacifico,
              ),
            ),
          ],
        ),
        CustomSecondaryButton(
          width: size.width * 0.07,
          height: size.height * 0.04,
          onTap: () {},
          iconData: Icons.notifications,
        ),
      ],
    );
  }
}
