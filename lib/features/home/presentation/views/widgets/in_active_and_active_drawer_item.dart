import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:response_dashboard/core/utils/app_style.dart';
import 'package:response_dashboard/features/home/model/drawer_item_model.dart';

class InActiveDrawerItem extends StatelessWidget {
  const InActiveDrawerItem({
    super.key,
    required this.drawerItemModel,
  });

  final DrawerItemModel drawerItemModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemModel.image),
      title: Text(drawerItemModel.title,
        style: AppStyles.styleRegular16(context).copyWith(color: Color(0xff064061)),
      ),
    );
  }
}

class ActiveDrawerItem extends StatelessWidget {
  const ActiveDrawerItem({
    super.key,
    required this.drawerItemModel,
  });

  final DrawerItemModel drawerItemModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemModel.image),
      title: Text(drawerItemModel.title,
        style: AppStyles.styleBold16(context).copyWith(color: Color(0xff064061)),
      ),
      trailing: Container(
        height: 48,
        width:3.267604351043701 ,
        color: Color(0xff4EB7F2),
      ),
    );
  }
}