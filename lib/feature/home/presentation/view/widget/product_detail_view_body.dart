import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/feature/home/data/model/product_datail_arg.dart';
import 'package:e_commerce_app/feature/home/data/model/product_item_list.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/build_counter_qty.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/favorit_bottom.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../data/model/product_model.dart';

class ProductDetailViewBody extends StatelessWidget {
  const ProductDetailViewBody({super.key});

  static const String routeName = '/product_detail';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final ProductDatailArg itemArgs =
        ModalRoute.of(context)!.settings.arguments as ProductDatailArg;
    final itemIndex = itemArgs.itemIndex;
    final ProductModel product = dummyProducts[itemIndex];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.transparentColor,
        title: Text(AppStrings.productDetail),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FavoriteButton(
              itemIndex: itemIndex,
              width: size.width * 0.08,
              height: size.height * 0.04,
            ),
          ),
        ],
      ),

      body: Stack(
        children: [
          Container(
            alignment: Alignment.topCenter,
            height: size.height * 0.5,
            width: double.infinity,
            decoration: BoxDecoration(color: AppColors.greyColor2),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                product.imageUrl,
                height: size.height * 0.35,
                fit: BoxFit.contain,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(top: size.height * 0.4),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(36),
                  topRight: Radius.circular(36),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.star,
                                  color: AppColors.amberColor,
                                  size: 18,
                                ),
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
                        BuilCounterQty(),
                      ],
                    ),

                    SizedBox(height: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          AppStrings.description,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          AppStrings.dummyDescription,
                          style: Theme.of(context).textTheme.labelLarge!
                              .copyWith(color: AppColors.greyColor),
                          maxLines: 8,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    const Spacer(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text.rich(
                          TextSpan(
                            text: '\$',
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                            children: [
                              TextSpan(
                                text: ' 120',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            minimumSize: Size(160, 40),
                            backgroundColor: AppColors.primaryColor,
                          ),
                          onPressed: () {},
                          icon: Icon(Icons.shopping_cart),
                          label: Text(AppStrings.addToCart),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
