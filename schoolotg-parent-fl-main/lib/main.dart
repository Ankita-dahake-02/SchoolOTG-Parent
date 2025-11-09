// ignore_for_file: unnecessary_import

import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_bloc.dart';
import 'package:schoolotg_parent/Bloc/ChangePassword/change_password_bloc.dart';
import 'package:schoolotg_parent/Bloc/SignIn/sign_in_bloc.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_bloc.dart';
import 'package:schoolotg_parent/firebase_services.dart';
import 'package:schoolotg_parent/Resource/LocaleStrings.dart';
import 'package:schoolotg_parent/Resource/language_controller.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/splash_screen.dart';
import 'package:schoolotg_parent/Resource/custom_theme.dart';
import 'package:get/get.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  Platform.isAndroid
      ? await Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: "AIzaSyDlkNk6DK-w7vzaftCv5d78hMDUxb5UwBk",
              appId: "1:830726981704:android:9a803cce7407f91a34707d",
              messagingSenderId: "830726981704",
              projectId: "parent-b5600",
              storageBucket: 'parent-b5600.firebasestorage.app'))
      : await Firebase.initializeApp();
  await FirebaseService().initNotifications();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthenticationBloc>(
          create: (BuildContext context) => AuthenticationBloc(),
        ),
        BlocProvider<SignInBloc>(
          create: (BuildContext context) => SignInBloc(),
        ),
        BlocProvider<AssignRoleBloc>(
          create: (BuildContext context) => AssignRoleBloc(),
        ),
        BlocProvider<ChangePasswordBloc>(
          create: (BuildContext context) => ChangePasswordBloc(),
        ),
      ],
      child: GetMaterialApp(
        translations: LocalString(),
        locale: Locale('en', 'US'),
        fallbackLocale: Locale('en', 'US'),
        initialBinding: BindingsBuilder(() {
          Get.put(LanguageController());
        }),
        theme: CustomTheme.lightTheme,
        home: SplashScreen(),
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: [
          const Locale('en', 'US'),
        ],
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
