import '../../../checkout/data/models/copoun_response_model/cart.dart';
import 'cart_product_model/cart_product_datum.dart';

class CartTotals {
  final double totalPrice;
  final double totalShippingCost;
  final double totalDiscount;

  const CartTotals({
    required this.totalPrice,
    required this.totalShippingCost,
    required this.totalDiscount,
  });

  double get grandTotal => totalPrice + totalShippingCost - totalDiscount;
}

CartTotals calculateCartTotals(List<CartProductDatum> items) {
  double totalPrice = 0;
  double totalShippingCost = 0;
  double totalDiscount = 0;

  for (final item in items) {
    final double price = (item.price as num).toDouble();
    final int quantity = item.quantity!;
    final double shipping = (item.shippingCost)!.toDouble();
    final double discount = (item.discount)!.toDouble();

    totalPrice += price * quantity;
    totalShippingCost += shipping;
    totalDiscount += discount;
  }

  return CartTotals(
    totalPrice: totalPrice,
    totalShippingCost: totalShippingCost,
    totalDiscount: totalDiscount,
  );
}

CartTotals calculateCartTotalsCopoun(List<Cart> items) {
  double totalPrice = 0;
  double totalShippingCost = 0;
  double totalDiscount = 0;

  for (final item in items) {
    final double price = (item.price as num).toDouble();
    final int quantity = item.quantity!;
    final double shipping = (item.shippingCost)!.toDouble();
    final double discount = (item.discount)!.toDouble();

    totalPrice += price * quantity;
    totalShippingCost += shipping;
    totalDiscount += discount;
  }

  return CartTotals(
    totalPrice: totalPrice,
    totalShippingCost: totalShippingCost,
    totalDiscount: totalDiscount,
  );
}
