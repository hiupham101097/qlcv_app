import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../controller/cubit/tenant/tenant_cubit.dart';
import 'layouts/tenant_layout.dart';

class TenantView extends StatelessWidget {
  TenantView({super.key});
  final viewKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TenantCubit(context),
      child: TenantLayout(viewKey, context),
    );
  }
}
