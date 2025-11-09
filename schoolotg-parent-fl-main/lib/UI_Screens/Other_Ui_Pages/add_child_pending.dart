import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/home_page.dart';

class AddChildPending extends StatefulWidget {
  const AddChildPending({super.key});

  @override
  State<AddChildPending> createState() => _AddChildPendingState();
}

class _AddChildPendingState extends State<AddChildPending> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu, size: 30, color: CustomColors.white),
          onPressed: () => Navigator.pushAndRemoveUntil(
              context, MaterialPageRoute(builder: (context) => HomePage()),(route)=>false),
        ),
        title: Text('appName'.tr),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 50.0),
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.hourglass_bottom,
                size: 200,
                color: CustomColors.darkblue,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15.0, right: 10.0),
                child: Text(
                  'pending_msg_1'.tr,
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'majalla',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
