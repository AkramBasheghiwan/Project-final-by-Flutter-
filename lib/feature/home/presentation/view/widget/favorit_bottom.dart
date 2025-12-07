import 'package:e_commerce_app/feature/home/presentation/view/widget/custom_secondry_botton.dart';
import 'package:flutter/material.dart';
import '../../../data/model/product_item_list.dart';
import '../../../data/model/product_model.dart';

class FavoriteButton extends StatefulWidget {
  final int itemIndex;
  final double height;
  final double width;
  const FavoriteButton({
    super.key,
    required this.itemIndex,
    required this.width,
    required this.height,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  @override
  Widget build(BuildContext context) {
    ProductModel product = dummyProducts[widget.itemIndex];
    return CustomSecondaryButton(
      width: widget.width,
      height: widget.height,
      onTap: () => setState(() {
        product = product.copyWith(isFavorit: !product.isFavorit);
        debugPrint(product.isFavorit.toString());
      }),
      iconData: product.isFavorit ? Icons.favorite : Icons.favorite_border,
    );
  }
}
