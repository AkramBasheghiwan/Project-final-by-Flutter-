import 'package:e_commerce_app/core/utils/app_strings.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/build_categories.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/grid_view_home_view.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/header_of_home_view.dart';
import 'package:e_commerce_app/feature/home/presentation/view/widget/product_detail_view_body.dart';
import 'package:flutter/material.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../data/model/categories_image_model.dart';
import '../../../data/model/product_datail_arg.dart';
import '../../../data/model/product_item_list.dart';
import 'build_carsousel_slider.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeaderOfHomeView(),

              SizedBox(height: size.height * 0.024),

              SizedBox(
                height: size.height * 0.06,
                width: double.infinity,
                child: TextField(
                  decoration: InputDecoration(
                    labelText: AppStrings.searchProduct,
                    labelStyle: const TextStyle(
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w600,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.primaryColor,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: AppColors.whiteColor,
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.024),
              BuilCarsouselSlider(),
              // FlutterCarousel.builder(
              //   options: FlutterCarouselOptions(
              //     height: size.height * 0.15,
              //     aspectRatio: 16 / 9,
              //     viewportFraction: 1.0,
              //     autoPlayCurve: Curves.fastOutSlowIn,
              //     // viewportFraction: 1.0,
              //     enlargeCenterPage: true,
              //     showIndicator: true,
              //     slideIndicator: CircularSlideIndicator(),
              //     autoPlay: true,
              //   ),
              //   itemCount: listCarsoleImages.length,
              //   itemBuilder:
              //       (BuildContext context, int itemIndex, int pageViewIndex) =>
              //           Carsouselwidege(itemIndex: itemIndex),
              // ),
              SizedBox(height: size.height * 0.024),

              SizedBox(
                height: size.height * 0.1,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoriesImageList.length,
                  itemBuilder: (context, index) =>
                      BuildCategories(itemIndex: index, onTap: () {}),
                ),
              ),
              SizedBox(height: size.height * 0.024),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.popularProduct,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    AppStrings.seeAll,
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              SizedBox(height: size.height * 0.024),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: size.height * 0.02,
                  crossAxisSpacing: size.height * 0.015,
                ),
                itemCount: dummyProducts.length,
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    final targetedProductItem = dummyProducts.firstWhere(
                      (item) => item.id == dummyProducts[index].id,
                    );
                    final targetedIndex = dummyProducts.indexOf(
                      targetedProductItem,
                    );
                    Navigator.of(context).pushNamed(
                      ProductDetailViewBody.routeName,
                      arguments: ProductDatailArg(itemIndex: targetedIndex),
                    );
                    //     .then((value) {
                    //   setState(() {});
                    //   filteredFood = food;
                    //   categoryChosenId = null;
                    //   debugPrint("The value returned in home: $value");
                    // });
                  },
                  child: GrideVeiwItem(itemIndex: index),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
