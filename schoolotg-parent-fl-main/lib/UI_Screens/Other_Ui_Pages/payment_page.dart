// import 'package:cc_avenue/cc_avenue.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/UI_Screens/Other_Ui_Pages/payment.dart';

class Paymentpage extends StatefulWidget {
  const Paymentpage({super.key});

  @override
  State<Paymentpage> createState() => _Paymentpagestate();
}

Future<void> initPlatformState() async {
  // Platform messages may fail, so we use a try/catch PlatformException.
  // try {
  //   await CcAvenue.cCAvenueInit(
  //       transUrl: 'https://secure.ccavenue.com/transaction/initTrans',
  //       accessCode: 'AVXN91HC29CE29NXEC',
  //       amount: '10',
  //       cancelUrl:
  //           'http://88.198.21.4:20080/vsys_payment_gw/ccavResponseHandler.php',
  //       currencyType: 'INR',
  //       merchantId: '232399',
  //       orderId: '519',
  //       redirectUrl:
  //           'http://88.198.21.4:20080/vsys_payment_gw/ccavResponseHandler.php',
  //       rsaKeyUrl: 'http://88.198.21.4:20080/vsys_payment_gw/GetRSA.php');
  // } on PlatformException {
  //   print('PlatformException');
  // }
}

class _Paymentpagestate extends State<Paymentpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "transaction".tr,
            style: TextStyle(fontStyle: FontStyle.normal),
          ),
        ),
        body: Container(
          margin: const EdgeInsets.all(10.0),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 5.0,
                spreadRadius: 1.0,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("enter_amount_to_pay".tr), Text("25000")],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("service_charge".tr), Text("875.0")],
              ),
              SizedBox(
                height: 30,
              ),
              Text(
                "total".tr,
                textAlign: TextAlign.center,
              ),
              Text(
                "25875.00",
                textAlign: TextAlign.center,
                style: TextStyle(fontStyle: FontStyle.normal, fontSize: 20),
              ),
              MaterialButton(
                // minWidth: 100,
                height: 30,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                ),
                onPressed: () {
                  // initPlatformState();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PaymentDetailPage()),
                  );
                },
                child: Text(
                  "proceed".tr,
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                color: Colors.amber[600],
              )
            ],
          ),
        ));
  }
}
