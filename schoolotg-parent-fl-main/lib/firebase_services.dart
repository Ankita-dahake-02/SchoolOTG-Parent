import 'dart:convert';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/MessageType.dart';

@pragma('vm:entry-point')
Future<void> handleBackgroundMessage(RemoteMessage? message) async {
  if (message == null) return;
  await Firebase.initializeApp();
  handleMessageResponse(message);
}

final _localNotification = FlutterLocalNotificationsPlugin();
final _androidchannel = const AndroidNotificationChannel(
    "high importance channel", "high importance notification",
    importance: Importance.defaultImportance);

void handleMessage(RemoteMessage? message) async {
  if (message == null) return;
  handleMessageResponse(message);
}

Future initLocalNotifications() async {
// const IOS= DarwinInitializationSettings();
  const android = AndroidInitializationSettings("@mipmap/ic_launcher");
  const settings = InitializationSettings(android: android);
  await _localNotification.initialize(settings);

  final platform = _localNotification.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();
  await platform?.createNotificationChannel(_androidchannel);
}

Future<void> handleMessageResponse(RemoteMessage message) async {
  final database =
      await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
  print("RemoteMessage---$message");
  final response = jsonDecode(message.data["response"]);
  print("response $response");
  final messageDTO = response["message"];
  final MessageType? messageType = await database.messageTypeDao
      .getMessagesByServerMessagTypeId(messageDTO["typeId"]);
  if (messageType == null) return;
  final notificationTitle = messageType.type;
  final notificationBody = messageDTO["text"];
  _localNotification.show(
      messageDTO["id"],
      notificationTitle,
      notificationBody,
      NotificationDetails(
          android: AndroidNotificationDetails(
        _androidchannel.id,
        _androidchannel.name,
        channelDescription: _androidchannel.description,
      )),
      payload: jsonEncode(message.toMap()));
}

Future<void> InitPushnotitficatios() async {
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, badge: true, sound: true);
  FirebaseMessaging.instance.getInitialMessage().then(handleMessage);
  FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
  FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  FirebaseMessaging.onMessage.listen((message) async {
    await handleMessageResponse(message);
  });
}

class FirebaseService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();
    final _fcmtoken = await _firebaseMessaging.getToken();
    print("Token:$_fcmtoken");
    InitPushnotitficatios();
    initLocalNotifications();
  }
}
