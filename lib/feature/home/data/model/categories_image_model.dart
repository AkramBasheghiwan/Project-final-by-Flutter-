import 'package:e_commerce_app/core/utils/app_assests.dart';

class CategoriesImageModel {
  final String image;
  final String title;

  CategoriesImageModel({required this.image, required this.title});
}

List<CategoriesImageModel> categoriesImageList = [
  CategoriesImageModel(image: AppAssets.burgerIcon, title: 'Burger'),
  CategoriesImageModel(image: AppAssets.pizzaIcon, title: 'Pizza'),
  CategoriesImageModel(image: AppAssets.pastaIcon, title: 'Pasta'),
  CategoriesImageModel(image: AppAssets.burgerIcon, title: 'Burger'),
  CategoriesImageModel(image: AppAssets.pizzaIcon, title: 'Pizza'),
  CategoriesImageModel(image: AppAssets.pastaIcon, title: 'Pasta'),
];
