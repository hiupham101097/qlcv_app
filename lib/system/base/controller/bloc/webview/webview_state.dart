import 'package:equatable/equatable.dart';

import '../../../model/category/status_bloc.dart';


// ignore: must_be_immutable
class WebviewState extends Equatable {
  WebviewState(
      {this.status = BlocStatus.initial,
      this.hasReachedMax = false,
      this.ischat = false,
      this.view});

  final BlocStatus? status;
  final bool hasReachedMax;
  final bool? ischat;
  String? view;

  WebviewState copyWith(
      {BlocStatus? status, bool? hasReachedMax, String? view,  bool? ischat}) {
    return WebviewState(
      status: status ?? this.status,
      view: view ?? this.view,
      ischat: ischat ?? this.ischat,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [status, hasReachedMax, view, ischat];
}
