import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../checkout/data/models/checkout_response_model/checkout_response_model.dart';
import 'widgets/reciept_view_body.dart';

@RoutePage()
class RecieptViewPage extends StatelessWidget {
  const RecieptViewPage({super.key, required this.checkoutResponse});
  final CheckoutResponseModel checkoutResponse;
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: RecieptViewBody(checkoutResponse: checkoutResponse));
  }
}
