import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../controller/bloc/profile/profile_bloc.dart';
import '../../../controller/bloc/profile/profile_event.dart';
import 'layouts/profile_layout.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key,});
  static Route route() {
    return MaterialPageRoute<void>(
        builder: (_) => ProfileView(
            ));
  }

  final viewKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileBloc(context, )..add(ProfileFetched()),
      child: ProfileLayout(viewKey),
    );
  }
}
