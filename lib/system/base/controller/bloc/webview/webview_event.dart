import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

abstract class WebviewEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class WebviewFetched extends WebviewEvent {}

// ignore: must_be_immutable
class WebviewModelChange extends WebviewEvent {
  WebviewModelChange(this.view, this.isChat);

  String view;
  bool isChat;
  @override
  List<Object> get props => [view, isChat];
}

// ignore: must_be_immutable
class ChangeTask extends WebviewEvent {
  ChangeTask(this.title, this.url, this.context, this.checkChat);

  late String title;
  late String url;
  late BuildContext context;
  late String checkChat;

  @override
  List<Object> get props => [title, url, context, checkChat];
}

// ignore: must_be_immutable
class ChangeToChat extends WebviewEvent {
  ChangeToChat(this.title, this.url, this.context, this.checkChat, this.view, this.webViewController);

  late String title;
  late String url;
  late BuildContext context;
  late String checkChat;
  late String view;
  late InAppWebViewController webViewController;


  @override
  List<Object> get props => [title, url, context, checkChat, view];
}


 