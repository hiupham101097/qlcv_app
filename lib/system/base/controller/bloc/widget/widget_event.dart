import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

abstract class WidgetEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class WidgetFetched extends WidgetEvent {}

// ignore: must_be_immutable
class WidgetModelChange extends WidgetEvent {
  WidgetModelChange(this.view, this.isChat);

  String view;
  bool isChat;
  @override
  List<Object> get props => [view, isChat];
}

// ignore: must_be_immutable
class WidgetChangeTask extends WidgetEvent {
  WidgetChangeTask(this.title, this.url, this.context, this.checkChat);

  late String title;
  late String url;
  late BuildContext context;
  late String checkChat;

  @override
  List<Object> get props => [title, url, context, checkChat];
}

// ignore: must_be_immutable
class WidgetChangeToChat extends WidgetEvent {
  WidgetChangeToChat(this.title, this.url, this.context, this.checkChat, this.view, this.webViewController);

  late String title;
  late String url;
  late BuildContext context;
  late String checkChat;
  late String view;
  late InAppWebViewController webViewController;


  @override
  List<Object> get props => [title, url, context, checkChat, view];
}


 