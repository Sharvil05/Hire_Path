


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:preplink/student/studenthome.dart';

class BuyScreen extends StatefulWidget {
  final Map<String, dynamic> studentData;
  const BuyScreen({super.key, required this.studentData});

  @override
  State<BuyScreen> createState() => _BuyScreenState();
}

class _BuyScreenState extends State<BuyScreen> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();

    // Event listeners for success, error, and external wallet
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  // void _handlePaymentSuccess(PaymentSuccessResponse response) {
  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(const SnackBar(content: Text("Payment Successful ✅")));

  //   // Redirect to home page
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(builder: (_) => const SHomeScreen()),
  //   );
  // }
    void _handlePaymentSuccess(PaymentSuccessResponse response) async {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Payment Successful ✅")),
  );

  try {
    // Update subscription status in Firestore
    await FirebaseFirestore.instance
        .collection('StudentInfo')
        .doc(widget.studentData['uid'])
        .update({'subscriptionStatus': 'active'});

    // Redirect to home page
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SHomeScreen()),
    );
  } catch (e) {
    debugPrint('Error updating subscription: $e');
  }
}

  void _handlePaymentError(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Payment Failed ❌ ${response.message}")),
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("External Wallet: ${response.walletName}")),
    );
  }

  void openCheckout() {
    var options = {
      'key':
          'rzp_test_RamI9FZJhOIAax', // ⚠️ replace with your Razorpay test/live key
      'amount': 3, // 199.00 INR in paise
      'name': 'PrepLink',
      'description': 'Premium Subscription',
      'prefill': {
        'contact': widget.studentData['Mobile'] ?? '',
        'email': widget.studentData['email'] ?? '',
      },
      'external': {
        'wallets': ['paytm'],
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(
          "Buy Subscription",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF00695C),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/scanner.jpg", height: 220, width: 220),
            const SizedBox(height: 40),
            Text(
              "Scan or Pay ₹199 to unlock Premium Access",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: openCheckout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Proceed to Pay ₹199",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
