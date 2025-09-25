import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'dart:developer';

class PaymentService {
  final Razorpay _razorpay = Razorpay();
  final double commissionRate = 0.07; // 7%

  PaymentService() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void openCheckout({required int amountInRupees, required String name, required String email, required String contact, String? orderId}) {
    final options = {
      'key': 'rzp_test_your_key_here',
      'amount': amountInRupees * 100,
      'name': name,
      'description': 'BuildMate payment',
      if (orderId!=null) 'order_id': orderId,
      'prefill': {'contact': contact, 'email': email},
    };
    try { _razorpay.open(options); } catch (e) { log('Error opening checkout: \$e'); }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    log('Payment success: ' + response.paymentId!);
    // IMPORTANT: Verify payment on server, then create escrow record via backend or update Firestore.
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    log('Payment error: \${response.code} - \${response.message}');
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    log('External wallet: ' + response.walletName!);
  }

  void dispose() { _razorpay.clear(); }
}
