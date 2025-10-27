import 'package:equatable/equatable.dart';

import '../../../model/category/status_bloc.dart';

// ignore: must_be_immutable
class WidgetValueState extends Equatable {
  WidgetValueState({
    this.status = BlocStatus.initial,
    this.hasReachedMax = false,
    this.view,
  });

  final BlocStatus? status;
  final bool hasReachedMax;
  String? view;

  WidgetValueState copyWith({
    BlocStatus? status,
    bool? hasReachedMax,
    String? view,
    int? refreshKey,
  }) {
    return WidgetValueState(
      status: status ?? this.status,
      view: view ?? this.view,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object?> get props => [status, hasReachedMax, view];
}
