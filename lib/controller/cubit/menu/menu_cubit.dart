
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../system/_variables/storage/fcm_storage_data.dart';
import '../../../system/_variables/storage/global_params.dart';
import '../../../system/base/controller/Api/device_token/api_device_token_component.dart';
import '../../../system/base/user/user_data_component.dart';
import '../../../view/login/login_view.dart';

class MenuControllerCubit extends Cubit {
  MenuControllerCubit() : super(null);

  Future<void> logout() async {
    ApiDeviceTokenComponent().delete(GlobalParams.deviceToken);
    GlobalParams.clearAll();
    /// remove store data on your phone
    await FCMStorageData.removeToken();
    await FCMStorageData.removeDeviceId();
    await UserDataComponent().removeAppToken();

  }

  void userLogout(BuildContext context) async {

    ApiDeviceTokenComponent().delete(GlobalParams.deviceToken);
    GlobalParams.clearAll();
    /// remove store data on your phone
    await FCMStorageData.removeToken();
    await FCMStorageData.removeDeviceId();
    await UserDataComponent().removeAppToken();



    // ignore: use_build_context_synchronously
    Navigator.of(context, rootNavigator: true).pushReplacement(
      MaterialPageRoute(builder: (context) => LoginView()),
    );
  }
}
