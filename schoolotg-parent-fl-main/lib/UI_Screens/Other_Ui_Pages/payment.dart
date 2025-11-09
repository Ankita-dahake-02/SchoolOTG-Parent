import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentDetailPage extends StatefulWidget {
  const PaymentDetailPage({super.key});

  @override
  State<PaymentDetailPage> createState() => _PaymentDetailPageState();
}

class _PaymentDetailPageState extends State<PaymentDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("transaction_detail".tr),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage("assets/images/right1.png"),
            backgroundColor: Colors.white,
          ),
          Text(
            "Success",
            style: TextStyle(
                fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
          ),
          Card(
            margin: EdgeInsets.all(10),
            color: Colors.white,
            child: Column(
              children: [
                SizedBox(height: 10,),
                DetailRow(
                  "Child",
                  "Rudransh Chavan",
                ),
                DetailRow(
                  "Batch",
                  "Demo_Daycare",
                ),
                DetailRow(
                  "Transaction Id ",
                  "111111111111111",
                ),
                DetailRow(
                  "Bank Ref. No.",
                  "111313213213123",
                ),
                DetailRow(
                  "Payment Mode",
                  "UPI",
                ),
                DetailRow(
                  "Date",
                  "30 March 2024",
                ),
                DetailRow(
                  "Time",
                  "4:41:57 PM",
                ),
                DetailRow(
                  "Amount",
                  "9989.0",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget DetailRow(label, value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10, left: 10),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
                fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
                fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );
}
// class DetailRow extends StatelessWidget {
//   final String label;

//   final String value;

//   const DetailRow({
//     super.key,
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: Text(
//             label,
//             style: TextStyle(
//                 fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold),
//           ),
//         ),
//         Expanded(
//           child: Text(
//             value,
//             style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.grey,
//                 fontWeight: FontWeight.bold),
//           ),
//         ),
//       ],
//     );
//   }
// }
