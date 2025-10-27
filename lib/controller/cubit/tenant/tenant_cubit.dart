import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qlcv_app/system/_variables/storage/global_params.dart';
import 'package:uuid/uuid.dart';
import '../../../../main.dart';
import '../../../../system/_variables/http/qlcv_app_http.dart';
import '../../../../system/_variables/storage/fcm_storage_data.dart';
import '../../../system/_variables/http/app_http_model.dart';
import '../../../system/base/controller/Api/user/user_component.dart';
import '../../../system/base/model/category/token_model.dart';
import '../../../system/base/user/user_data_component.dart';
import '../../../view/home/home_view.dart';

class TenantCubit extends Cubit{
  TenantCubit( BuildContext initialState) : super(null);

  // ignore: empty_constructor_bodies
  Future<void> joinTenant(
      BuildContext context, int tenantId, String tenantName) async {
    GlobalParams.clearAll();

    var tokenResult = await UserComponent().joinTenant(tenantId, tenantName);
    if (tokenResult.status == AppHttpModelStatus.Success) {
       GlobalParams.setOpenSetWebToken(true);
      GlobalParams.setEncryptedToken(tokenResult.value!.encryptedAccessToken!);

      await buildAppInfomation(tokenResult.value!);

      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(
            builder: (context) => HomeView()),
      );
    } else {
      // ignore: use_build_context_synchronously
      await showDialog<String>(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: Text(tokenResult.message!),
          content: Text(tokenResult.details!),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, 'OK'),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> buildAppInfomation(TokenModel token) async {
    await UserDataComponent().setAppToken(token.accessToken);

    await UserDataComponent().setEncrptedAuthToken(token.encryptedAccessToken!);

    /// set deviceId
    // ignore: prefer_const_constructors, unnecessary_new
    await FCMStorageData.setDeviceId(new Uuid().v4());
    var userLogin = await UserComponent().getCurrentUser();
    var menus = await UserComponent().getUserMenus();

    // ignore: unnecessary_null_comparison
    if (userLogin != null &&
        userLogin.status == AppHttpModelStatus.Success &&
        userLogin.value != null &&
        userLogin.value!.id != 0) {
        GlobalParams.setAuthToken(token.accessToken);
        GlobalParams.setEncryptedToken(token.encryptedAccessToken!);
        var tokenData = await GlobalParams.getAuthToken();
        var encryptedToken =  GlobalParams.getEncryptedToken();
      var accessTokenData =
          'accessToken=${Uri.encodeComponent(tokenData!.replaceAll("Bearer", "").trim())}&encryptedAccessToken=${Uri.encodeComponent(encryptedToken!)}';
      QlcvAppHttp.qlcvUrl("/web-view/setToken3?$accessTokenData");
      if (menus.value != null) {
        // GlobalParams.setListUrl(  menus.value!);
        // globalModel.menus = menus.value;
      }

      GlobalParams.setUserData(userLogin.value!);
    }
  }
}
