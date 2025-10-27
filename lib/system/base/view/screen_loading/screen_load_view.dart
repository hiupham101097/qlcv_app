// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:qlcv_app/view/home/home_view.dart';
import 'package:qlcv_app/view/login/login_view.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../main.dart';
import '../../../_variables/storage/storage_data.dart';
import '../../config/config_firebase.dart';
import '../../config/config_info.dart';
import '../../config/config_notifi.dart';
import 'layouts/screen_load_layout.dart';

// ignore: use_key_in_widget_constructors
class SplashScreenView extends StatefulWidget {
  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenViewState createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  double textOpacity = 0.0;
  double logoOpacity = 0.0;
  String? token;
  BuildContext? diaglogContext;

  @override
  void initState() {
    super.initState();
    startApp();
  }

  @override
  void dispose() {
    diaglogContext = null;
    super.dispose();
  }

  /// Hàm khởi tạo các cấu hình và điều hướng
  Future<void> startApp() async {
    await Future.wait([initializeFirebase()]);

    // // Nếu đã có token, chuyển luôn không cần đợi animation
    // if (token != null && token!.isNotEmpty) {
    //   // ignore: use_build_context_synchronously
    //   Navigator.pushReplacementNamed(context, '/home');
    //   return;
    // }

    // Hiệu ứng animation
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() => textOpacity = 1.0);
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() => logoOpacity = 1.0);
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() => logoOpacity = 0.0);
    });

    // Chờ hết animation rồi điều hướng
    Future.delayed(const Duration(seconds: 5), () {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          diaglogContext = context;
          return const AlertDialog(
            content: Row(
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 16),
                Text("Đang xử lý..."),
              ],
            ),
          );
        },
      );
      if (token == null) {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                LoginView(diaglogContext: diaglogContext),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  const begin = Offset(1.0, 0.0); // 👈 Trái ➝ phải
                  const end = Offset.zero;
                  final tween = Tween(
                    begin: begin,
                    end: end,
                  ).chain(CurveTween(curve: Curves.easeInOut));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
          ),
        );
      } else {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => HomeView(diaglogContext: diaglogContext,),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  const begin = Offset(1.0, 0.0); // 👈 Trái ➝ phải
                  const end = Offset.zero;
                  final tween = Tween(
                    begin: begin,
                    end: end,
                  ).chain(CurveTween(curve: Curves.easeInOut));
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
          ),
        );
      }
    });
  }

  // Kết nối Firebase
  Future<void> initializeFirebase() async {
    await StartFirebase.initFirebase();
    await StartFirebase.configFirebase();
    await StartNotification.configNotification();

    remoteMessage = await StartFirebase.getMessage();
    loadUserModel();
    // loadListCity();
  }

  /// Gọi API để lấy thông tin user
  Future<void> loadUserModel() async {
    token = await StorageData.getValue('token');
    if (token != null) {
      await buildUserInfomation(token!);
    }
  }

  /// Gọi API để lấy danh sach thanh pho
  // Future<void> loadListCity() async {
  //   var city = await ProvincesBaseApi().fetchProvinceDetail();

  //   GlobalParams.setCity(city.value!);
  // }

  /// Lấy token từ local storage (nếu có)
  Future<void> loadFromLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    token = prefs.getString("auth_token");
    // ignore: avoid_print
    print("✅ Local Storage Token: $token");
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreenLayout(
      textOpacity: textOpacity,
      logoOpacity: logoOpacity,
    );
  }
}
