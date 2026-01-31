class PaymentInfo {
  final String paymentOption;

  PaymentInfo({required this.paymentOption});

  Map<String, dynamic> toMap() {
    return {'paymentOption': paymentOption};
  }

  factory PaymentInfo.fromMap(Map<String, dynamic> map) {
    return PaymentInfo(paymentOption: map['paymentOption'] ?? '');
  }
}
