import 'package:e_commerce_app/feature/home/data/model/product_item_list.dart';
import 'package:e_commerce_app/feature/home/data/model/product_model.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/build_grid_view_card.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/favorit_bottom.dart';
import 'package:flutter/material.dart';

import '../../../../../core/utils/app_colors.dart';

class GrideVeiwItem extends StatelessWidget {
  final int itemIndex;
  const GrideVeiwItem({super.key, required this.itemIndex});

  @override
  Widget build(BuildContext context) {
    ProductModel product = dummyProducts[itemIndex];
    return BuildGridViewCard(
      children: [
        Expanded(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.blackColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  image: DecorationImage(
                    image: AssetImage(product.imageUrl),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: FavoriteButton(
                  itemIndex: itemIndex,
                  width: 30,
                  height: 30,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${product.price}',
                    style: const TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.star, color: AppColors.amberColor, size: 18),
                      Text(
                        product.rating.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
