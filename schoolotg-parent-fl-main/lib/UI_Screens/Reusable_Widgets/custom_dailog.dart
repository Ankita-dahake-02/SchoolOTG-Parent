import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showCustomDialog(BuildContext context, String message, String messageType,
    VoidCallback onPressed, bool isbarrierDismissible) {
  showDialog(
      context: context,
      barrierDismissible: isbarrierDismissible,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => isbarrierDismissible,
          child: AlertDialog(
            contentPadding: const EdgeInsets.only(top: 10, right: 5, left: 5),
            actionsPadding: EdgeInsets.zero,
            icon: messageType == "error"
                ? const Icon(
                    Icons.cancel,
                    size: 50,
                    color: Colors.red,
                    grade: 20,
                  )
                : const Icon(
                    Icons.verified,
                    size: 50,
                    grade: 20,
                  ),
            iconPadding: const EdgeInsets.only(top: 10),
            content: Text(
              message,
              textAlign: TextAlign.center,
            ),
            contentTextStyle: const TextStyle(fontSize: 18, color: Colors.grey),
            actions: [
              TextButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                      textStyle: const TextStyle(fontSize: 18)),
                  child: Text(
                    "ok".tr,
                    style: TextStyle(
                        color: Colors.grey, fontWeight: FontWeight.bold),
                  ))
            ],
          ),
        );
      });
}

void displaysnackbar(msg, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Center(child: Text(msg)),
    duration: Duration(seconds: 1),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
    backgroundColor: Colors.black.withOpacity(0.5),
  ));
}
