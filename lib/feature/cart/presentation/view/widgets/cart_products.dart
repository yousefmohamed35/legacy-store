import 'package:flutter/material.dart';
import '../../../data/models/cart_product_model/cart_product_datum.dart';
import 'cart_product_cart.dart';

class CartProducts extends StatelessWidget {
  const CartProducts({super.key, required this.cartProducts});
  final List<CartProductDatum> cartProducts;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        cartProducts.length,
        (index) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: CartProductCard(cartProduct: cartProducts[index]),
        ),
      ),
    );
  }
}
