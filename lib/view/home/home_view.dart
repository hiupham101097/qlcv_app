import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlcv_app/system/base/controller/bloc/widget/widget_bloc.dart';

import '../../controller/bloc/home/home_bloc.dart';
import '../../controller/bloc/home/home_event.dart';

import '../../system/base/controller/bloc/webview/webview_bloc.dart';
import '../../system/base/controller/bloc/webview/webview_event.dart';
import '../../system/base/controller/bloc/widget/widget_event.dart';
import 'layouts/home_layout.dart';

// ignore: must_be_immutable
class HomeView extends StatelessWidget {
  // ignore: use_key_in_widget_constructors
  HomeView({this.diaglogContext});

  final viewKey = GlobalKey<FormState>();
  BuildContext? diaglogContext;
  // ignore: unused_field
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (BuildContext context) =>
              HomeBloc(context)..add(HomeFetched()),
        ),
        BlocProvider<WebviewBloc>(
          create: (BuildContext context) =>
              WebviewBloc(context)..add(WebviewFetched()),
        ),
        BlocProvider<WidgetBloc>(
          create: (BuildContext context) =>
              WidgetBloc(context)..add(WidgetFetched()),
        ),
      ],
      child: HomeLayout(diaglogContext: diaglogContext),
    );
  }
}
