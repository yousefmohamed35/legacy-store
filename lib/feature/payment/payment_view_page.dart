import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

@RoutePage()
class PaymentViewPage extends StatefulWidget {
  const PaymentViewPage({super.key});

  @override
  State<PaymentViewPage> createState() => _PaymentViewPageState();
}

class _PaymentViewPageState extends State<PaymentViewPage> {
  late final WebViewController controller;
  bool isLoading = true; // للتحكم في ظهور اللودر

  final String htmlData = '''
<html lang="en">
<head>
    <script src="https://test-gateway.mastercard.com/checkout/version/59/checkout.js"></script>
    <script type="text/javascript">
        function errorCallback(error) { console.log(JSON.stringify(error)); }
        function cancelCallback() { console.log('Payment cancelled'); }
        function completeCallback() { console.log('Payment completed'); }

        Checkout.configure({
            session: { id: 'SESSION0002226677384M23070401N5' },
            order: {
                amount: function () { return 100 + 0; },
                currency: 'EGP',
                description: 'Pay Invoices',
                id: 7768374,
            },
            interaction: {
                operation: 'PURCHASE',
                merchant: {
                    name: 'Legacy Store',
                    address: { line1: 'Cairo,Egypt', line2: 'Smart Village' }
                }
            },
        });
    </script>
    <title>Legacy Store</title>
</head>
<body>
    <script>
        Checkout.showPaymentPage();
    </script>
</body>
</html>
''';

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) {
            setState(() {
              isLoading = false; // الصفحة انتهت من التحميل
            });
          },
        ),
      )
      ..loadHtmlString(htmlData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          WebViewWidget(controller: controller),
          if (isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
