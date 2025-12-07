import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/feature/home/data/model/product_datail_arg.dart';
import 'package:e_commerce_app/feature/home/data/model/product_item_list.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/product_detail_view_body.dart';

import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final favoriteProduct = dummyProducts
        .where((productItem) => productItem.isFavorit == true)
        .toList();

    if (favoriteProduct.isEmpty) {
      return Center(
        child: Column(
          children: [
            Image.asset(
              'assets/images/empty_state.png',
              fit: BoxFit.cover,
              height: size.height * 0.5,
            ),
            Text(
              AppStrings.noFavoriteItemsFound,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemCount: favoriteProduct.length,
        itemBuilder: (context, index) => InkWell(
          onTap: () {
            int targetedIndex = dummyProducts.indexOf(favoriteProduct[index]);
            Navigator.of(context)
                .pushNamed(
                  ProductDetailViewBody.routeName,
                  arguments: ProductDatailArg(itemIndex: targetedIndex),
                )
                .then((value) {
                  setState(() {});
                  debugPrint("The value returned in favorites page: $value");
                });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 8.0),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.greyColor.withValues(alpha: 0.3),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  SizedBox(
                    height: size.height * 0.1,
                    width: size.width * 0.2,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.blackColor,
                        image: DecorationImage(
                          image: AssetImage(favoriteProduct[index].imageUrl),
                          fit: BoxFit.contain,
                        ),
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          favoriteProduct[index].name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          '\$ ${favoriteProduct[index].price}',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      final targetedItem = favoriteProduct[index];
                      int targetedIndex = favoriteProduct.indexOf(targetedItem);
                      setState(() {
                        favoriteProduct[targetedIndex] =
                            favoriteProduct[targetedIndex].copyWith(
                              isFavorit:
                                  !favoriteProduct[targetedIndex].isFavorit,
                            );
                        debugPrint(
                          favoriteProduct[targetedIndex].isFavorit.toString(),
                        );
                        favoriteProduct.remove(targetedItem);
                      });
                    },
                    icon: Icon(
                      Icons.favorite,
                      color: Theme.of(context).primaryColor,
                      size: size.height * 0.035,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
