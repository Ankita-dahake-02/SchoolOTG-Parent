import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Resource/colors.dart';

class LoginHelpPage extends StatefulWidget {
  const LoginHelpPage({super.key});

  @override
  State<LoginHelpPage> createState() => _LoginHelpPageState();
}

class _LoginHelpPageState extends State<LoginHelpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
          size: 30,
          color: CustomColors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('help'.tr),
        
      ),
    );
  }
}