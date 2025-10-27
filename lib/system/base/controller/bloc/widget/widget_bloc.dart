import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlcv_app/view/webview/webview_view.dart';

import '../../../model/category/status_bloc.dart';
import 'widget_event.dart';
import 'widget_state.dart';

class WidgetBloc extends Bloc<WidgetEvent, WidgetValueState> {
  WidgetBloc(BuildContext? context) : super(WidgetValueState()) {
    on<WidgetFetched>(
      _onWidgetFetched,
      transformer: throttleDroppable(throttleDuration),
    );
    on<WidgetModelChange>(_onGroupModalValues);
    on<WidgetChangeTask>(_onChangeTask);
    on<WidgetChangeToChat>(_onChangeToChat);
  }

  late Emitter<WidgetValueState> umit;

  Future<void> _onWidgetFetched(
    WidgetFetched event,
    Emitter<WidgetValueState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      if (state.status == BlocStatus.initial) {
        await _WidgetInit(emit);
      } else {
        await _WidgetReInit(emit);
      }
    } catch (_) {
      emit(state.copyWith(status: BlocStatus.failure));
    }
  }

  // ignore: non_constant_identifier_names
  Future<void> _WidgetInit(Emitter<WidgetValueState> emit) async {
    state.view = null;
    return emit(
      state.copyWith(
        view: "view",
        status: BlocStatus.success,
        hasReachedMax: false,
      ),
    );
  }

  // ignore: non_constant_identifier_names
  Future<void> _WidgetReInit(Emitter<WidgetValueState> emit) async {
    state.view = null;
    return emit(
      state.copyWith(
        view: "view",
        status: BlocStatus.success,
        hasReachedMax: false,
      ),
    );
  }

  Future<void> _onChangeTask(
    WidgetChangeTask event,
    Emitter<WidgetValueState> emit,
  ) async {
    state.view = null;

    Navigator.push(
      event.context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => WebviewView(
          title: event.title,
          url: event.url,
          checkChat: event.checkChat,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // 👈 Phải ➝ trái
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

    emit(state.copyWith(view: 'view'));
  }

  Future<void> _onChangeToChat(
    WidgetChangeToChat event,
    Emitter<WidgetValueState> emit,
  ) async {
    state.view = null;

    emit(state.copyWith(view: 'view'));
  }

  Future<void> _onGroupModalValues(
    WidgetModelChange event,
    Emitter<WidgetValueState> emit,
  ) async {
    state.view = null;

    
    emit(state.copyWith(view: 'view'));
  }
}
