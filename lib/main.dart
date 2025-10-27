import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'system/_variables/storage/global_params.dart';
import 'system/base/config/config_lifecycle.dart';
import 'system/base/config/config_maper.dart';
import 'system/base/config/config_notifi.dart';
import 'system/base/view/screen_loading/screen_load_view.dart';
import 'system/observice/app_observer.dart';
import 'view/home/home_view.dart';
import 'view/login/login_view.dart';

final FlutterLocalNotificationsPlugin notificationsPlugin =
    GlobalParams.getLocalNotificationsPlugin();
const AndroidNotificationChannel channel = AndroidNotificationChannel(
  'thongbao.net.vn',
  'Thông báo', // title, // description
  importance: Importance.high,
);
RemoteMessage? remoteMessage;
InAppWebViewController? webViewMainController;
String? token;
String? socalName;

final localhostServer = InAppLocalhostServer(documentRoot: 'assets');
int notifiCount = 0;
String? checkChat;
bool isChat = false;
DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // _checkPermissions();

  await FlutterDownloader.initialize(debug: true, ignoreSsl: false);

  Bloc.observer = AppObserver();

  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    await InAppWebViewController.setWebContentsDebuggingEnabled(kDebugMode);
  }

  StartMap.mapModal();

  runApp(const MyApp());
}

// Future<void> _checkPermissions() async {
//   var micStatus = await Permission.microphone.status;
//   if (!micStatus.isGranted && !micStatus.isPermanentlyDenied) {
//     await Permission.microphone.request();
//   }

//   var camStatus = await Permission.camera.status;
//   if (!camStatus.isGranted && !camStatus.isPermanentlyDenied) {
//     await Permission.camera.request();
//   }
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addObserver(this);

    notificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreenView(),
        '/home': (context) => HomeView(),
        '/login': (context) => LoginView(),
      },
    );
  }

  @override
  void initState() {
    super.initState();
    setupInteractedMessage();
    WidgetsBinding.instance.addObserver(
      LifecycleEventHandler(
        resumeCallBack: () async => setState(() {
          // globalModal.broadcastEventBus.fire(MessageModal("APP:ON"));
        }),
      ),
    );
  }

  void setupInteractedMessage() async {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      StartNotification.showRemoteMessage(message);
    });
  }
}
