import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class BuilCounterQty extends StatelessWidget {
  const BuilCounterQty({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 120,
      decoration: BoxDecoration(
        color: AppColors.greyColor2,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.remove, color: AppColors.blackColor),
            ),
            IconButton(
              onPressed: () {},
              icon: Text(
                '1',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(Icons.add, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
