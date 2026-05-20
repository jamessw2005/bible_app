import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';

class DonationService {

  static late Razorpay _razorpay;

  static void init(
    Function(PaymentSuccessResponse) onSuccess,
    Function(PaymentFailureResponse) onFailure,
    Function(ExternalWalletResponse) onExternalWallet,
  ) {

    _razorpay = Razorpay();

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      onSuccess,
    );

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      onFailure,
    );

    _razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      onExternalWallet,
    );

  }

  static void dispose() {
    _razorpay.clear();
  }
  static int lastAmount = 0;

  static void openPayment(int amount) {

    var options = {
      'key': 'rzp_test_SMpxPFESBOBm42',
      'amount': amount * 100, // in paise
      'name': 'Bible App',
      'description': 'Support the Mission',
      'prefill': {
        'contact': '',
        'email': '',
      },
      'theme': {
        'color': '#000000',
      }
    };
      lastAmount = amount;


    _razorpay.open(options);
  }

}