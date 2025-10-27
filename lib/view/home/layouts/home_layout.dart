import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../controller/bloc/home/home_bloc.dart';
import '../../../controller/bloc/home/home_state.dart';
import '../../../system/_variables/value/app_const.dart';
import '../../../system/_variables/value/app_style.dart';
import '../../../system/_variables/value/text_app_data.dart';
import '../../../system/base/model/category/status_bloc.dart';
import '../../../system/base/view/default_view/view_error.dart';
import '../../../system/base/view/default_view/view_init.dart';
import '../../../system/base/view/webview/layouts/webview_layout.dart';
import '../../menu/menu_view.dart';

// ignore: must_be_immutable, use_key_in_widget_constructors
class HomeLayout extends StatefulWidget {
  HomeLayout({super.key, this.diaglogContext});
  GlobalKey<FormState>? viewKey;
  BuildContext? diaglogContext;

  @override
  // ignore: library_private_types_in_public_api, no_logic_in_create_state
  State<StatefulWidget> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  GlobalKey<FormState>? viewKey;

  @override
  void initState() {
    super.initState();
    setState(() {}); // để rebuild UI
  }

  @override
  Widget build(Object context) {
    var url = '${AppConst.urlQLCV}/web-view/home';

    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        switch (state.status) {
          case BlocStatus.failure:
            return viewError(context);
          case BlocStatus.success:
            return Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: true,
                titleSpacing: 0.0,
                elevation: 1.0,
                backgroundColor: AppStyle.colors[0][4],
                title:
                    // ignore: avoid_unnecessary_containers
                    Container(
                      //margin: EdgeInsets.fromLTRB(0, 0, 130, 0),
                      child: Text(
                        TextAppData.getValue("home"),
                        style: TextStyle(color: AppStyle.colors[1][0]),
                      ),
                    ),
              ),
              drawer: Drawer(
                backgroundColor: AppStyle.colors[1][0],
                child: MenuView(),
              ),
              body: SizedBox.expand(
                child: AppWebViewLayout(
                  key: viewKey,
                  url: url.toString(),
                  diaglogContext: widget.diaglogContext,
                ),
              ),
            );
          default:
            return viewDefault(TextAppData.getValue("home"));
        }
      },
    );
  }
}
