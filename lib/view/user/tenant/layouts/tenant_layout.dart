import 'package:flutter/material.dart';
import 'package:qlcv_app/system/_variables/storage/global_params.dart';
import '../../../../controller/cubit/tenant/tenant_cubit.dart';
import '../../../../system/_variables/value/app_style.dart';
import '../../../../system/_variables/value/text_app_data.dart';
import '../../../../system/base/model/data/data_tenant_modal.dart';
import '../../../../system/base/view/default/default_view.dart';
import '../../../../system/base/model/model_scaffold/view_content_modal.dart';
import '../../../../system/base/view/default_view/view_scaffold_layout.dart';
import '../../../menu/menu_view.dart';

// ignore: must_be_immutable
class TenantLayout extends DefaultView {
  // ignore: use_key_in_widget_constructors
  TenantLayout(GlobalKey<FormState>? key, BuildContext? context) : super(null);
  final ViewContentModal viewContentModal = ViewContentModal.instance();
  GlobalKey<FormState>? viewKey;

  @override
  Widget build(BuildContext context) {
    viewContentModal.title = Text(TextAppData.getValue("chooseTenants"));
    viewContentModal.drawer = Drawer(child: MenuView());
    // ignore: avoid_unnecessary_containers
    viewContentModal.body = Container(
      child: Column(
        children: _listWidgetTenant(
          context,
          GlobalParams.getUserData()!.listTenant,
        ),
      ),
    );
    return ViewScaffoldLayout();
  }
}

List<Widget> _listWidgetTenant(
  BuildContext context,
  List<DataTenantModal>? listTenant,
) {
  List<Widget> listD = [];
  var controller = TenantCubit(context);

  for (var item in listTenant!) {
    listD.add(
      Container(
        padding: const EdgeInsets.only(top: 5),
        child: Container(
          color: AppStyle.colors[0][4],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButton(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          alignment: Alignment.center,
                          child: CircleAvatar(
                            backgroundColor: AppStyle.colors[1][0],
                            child: Icon(
                              Icons.home,
                              color: AppStyle.colors[2][0],
                              size: 17.0,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            item.name,
                            style: TextStyle(color: AppStyle.colors[1][0]),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(5),
                      child: Icon(
                        Icons.chevron_right,
                        color: AppStyle.colors[1][7],
                        size: 17,
                      ),
                    ),
                  ],
                ),
                onPressed: () {
                  controller.joinTenant(context, item.id, item.tenancyName);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  return listD;
}
