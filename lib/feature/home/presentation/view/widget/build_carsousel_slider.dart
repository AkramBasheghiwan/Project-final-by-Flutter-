import 'package:e_commerce_app/feature/home/data/model/carsole_slider_model.dart';
import 'package:flutter/material.dart';

class BuilCarsouselSlider extends StatelessWidget {
  const BuilCarsouselSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.15,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(16.0),
          child: Image(
            image: AssetImage(listCarsoleImages[0].imageUrle),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
