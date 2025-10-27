// ignore_for_file: constant_pattern_never_matches_value_type
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../main.dart';
import '../../../system/_variables/value/app_style.dart';
import '../../../system/_variables/value/text_app_data.dart';
import '../../../system/base/controller/bloc/webview/webview_bloc.dart';
import '../../../system/base/controller/bloc/webview/webview_state.dart';
import '../../../system/base/controller/functions/callback.dart';
import '../../../system/base/model/category/status_bloc.dart';
import '../../../system/base/view/default_view/view_error.dart';
import '../../../system/base/view/default_view/view_init.dart';
import '../../../system/base/view/webview/layouts/webview_layout.dart';
import '../../menu/menu_view.dart';

// ignore: must_be_immutable
class WebviewLayout extends StatefulWidget {
  WebviewLayout({super.key, this.title, this.url, this.checkChat});

  String? title;
  String? url;
  String? checkChat;

  @override
  State<StatefulWidget> createState() => _WebviewLayoutState();
}

class _WebviewLayoutState extends State<WebviewLayout> {
  final viewKey = GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  Future<bool> _willPopCallback(String? url) async {
    if (webViewMainController != null) {
      bool canNavigate = await webViewMainController!.canGoBack();
      if (canNavigate) {
        webViewMainController!.goBack();
        setState(() {
          if (checkChat == "chat") {
            checkChat = "task";
          } else {
            checkChat = "chat";
          }
        });
        return false;
      } else {
        // ignore: use_build_context_synchronously
        Navigator.of(context).pop();
        return true;
      }
    } else {
      Navigator.of(context).pop();
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WebviewBloc, WebviewState>(
      builder: (context, state) {
        switch (state.status) {
          case BlocStatus.failure:
            return viewError(context);
          case BlocStatus.success:
            // ignore: deprecated_member_use
            return WillPopScope(
              onWillPop: () => CallBack.willPopCallback(
                widget.url,
                webViewMainController!,
                context,
              ),
              child: Scaffold(
                key: _key,
                backgroundColor: AppStyle.colors[1][0],
                appBar: AppBar(
                  automaticallyImplyLeading: true,
                  titleSpacing: 0.0,
                  elevation: 1.0,
                  backgroundColor: AppStyle.colors[0][4],
                  leading: IconButton(
                    onPressed: () => _willPopCallback(widget.url),
                    icon: Icon(Icons.arrow_back, color: AppStyle.colors[1][0]),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      IconButton(
                        onPressed: () => _key.currentState!.openDrawer(),
                        icon: Icon(Icons.menu, color: AppStyle.colors[1][0]),
                      ),
                      const SizedBox(width: 15),
                      // ignore: avoid_unnecessary_containers
                      Container(
                        //margin: EdgeInsets.fromLTRB(0, 0, 130, 0),
                        child: widget.checkChat == 'chat'
                            ? Text(
                                TextAppData.getValue("messages"),
                                style: TextStyle(
                                  color: AppStyle.colors[1][0],
                                  fontFamily: 'Inter',
                                ),
                              )
                            : Text(
                                widget.title.toString(),
                                style: TextStyle(
                                  color: AppStyle.colors[1][0],
                                  fontFamily: 'Inter',
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
                drawer: Drawer(
                  backgroundColor: AppStyle.colors[1][0],
                  shadowColor: AppStyle.colors[1][0],
                  child: MenuView(),
                ),
                body: SizedBox.expand(
                  child: AppWebViewLayout(
                    key: viewKey,
                    url: widget.url.toString(),
                  ),
                ),
              ),
            );
          default:
            return viewDefault(widget.title);
        }
      },
    );
  }
}
