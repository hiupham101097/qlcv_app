// ignore_for_file: file_names, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../main.dart';
import '../../../_variables/storage/global_params.dart';
import '../bloc/webview/webview_bloc.dart';
import '../bloc/webview/webview_event.dart';

class WebToMobile {
  static bool _isHandlerAdded = false;

  static Future<void> webToMobile(
    InAppWebViewController controller,
    BuildContext context,
    String? title,
  ) async {
    // Nếu handler đã thêm rồi thì bỏ qua, tránh bị gọi 2-3 lần
    if (_isHandlerAdded) return;
    _isHandlerAdded = true;

    controller.addJavaScriptHandler(
      handlerName: 'webToMobile',
      callback: (args) async {
        debugPrint('🟡 WebToMobile args: $args');
        if (args.isEmpty) return;

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("SETTOKEN", "false");

        final action = args[0];

        switch (action) {
          case "SETCOOKIE":
            break;

          case "sendTask":
            checkChat = "task";
            title = "Công việc";
            context.read<WebviewBloc>().add(WebviewModelChange('V', false));
            break;

          case "sendMess":
            checkChat = "chat";
            context.read<WebviewBloc>().add(WebviewModelChange('V', true));
            break;

          case "task":
            checkChat = 'task';
            final urlTask = GlobalParams.listUrl
                .where((w) => w.code?.contains("QLCVTASK") ?? false)
                .firstOrNull;
            if (urlTask?.url != null) {
              context.read<WebviewBloc>().add(
                    ChangeTask(
                      'Danh sách công việc',
                      urlTask!.url!,
                      context,
                      checkChat!,
                    ),
                  );
            }
            break;

          case "message":
            checkChat = "task";
            final urlChat = GlobalParams.listUrl
                .where((w) => w.code?.contains("LISTCHATQLCV") ?? false)
                .firstOrNull;
            if (urlChat?.url != null) {
              context.read<WebviewBloc>().add(
                    ChangeTask(
                      "Danh sách tin nhắn",
                      urlChat!.url!,
                      context,
                      checkChat!,
                    ),
                  );
            }
            break;
        }
      },
    );
  }

  /// Dọn flag khi cần reset (VD: khi thay toàn bộ WebView)
  static void resetHandler() {
    _isHandlerAdded = false;
  }
}

class MobileToweb {
  static void mobiToWeb(
    InAppWebViewController controller,
    String key,
    String data1, {
    String? data2 = "",
    String? data3 = "",
    String? data4 = "",
    String? data5 = "",
  }) {
    controller.evaluateJavascript(
      source:
          'mobileToWeb("$key", "$data1", "$data2", "$data3", "$data4", "$data5")',
    );
  }
}
