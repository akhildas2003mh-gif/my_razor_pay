import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class MyPayment extends StatefulWidget {
  const new({super.key});

  @override
  State<MyPayment> createState() => _MyPaymentState();
}

class _MyPaymentState extends State<MyPayment> {
  late Razorpay _razorpay;

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    print("payment success:${response.data}");
    // Do something when payment succeeds
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Do something when payment fails
    print("payment error:${response.message} ");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
    print("payment wallet:${response.walletName}");
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void checkout(
    int amt,
    String Name,
    String description,
    String number,
    String email,
  ) {
    var options = {
      'key': 'rzptestPNY7cIcQ0NlTaN',
      'amount': amt * 100,
      'name': Name,
      'description': description,
      'retry': {'enable': true, 'max_count': 1},
      'send_sms_hash': true,
      'prefill': {'contact': number, 'email': email},
      'external': {
        'wallets': ["paytm"],
      },
    };
    _razorpay.open(options);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {},
          child: Text(" Proceed to CheckOut >>>"),
          style: ElevatedButton.styleFrom(
            minimumSize: Size(300, 45),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
      ),
    );
  }
}
