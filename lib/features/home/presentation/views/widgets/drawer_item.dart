import 'package:flutter/material.dart';

import 'package:response_dashboard/features/home/model/drawer_item_model.dart';

import 'in_active_and_active_drawer_item.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({super.key, required this.drawerItemModel, required this.isActive});
  final DrawerItemModel drawerItemModel;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return isActive? ActiveDrawerItem(drawerItemModel: drawerItemModel,) : InActiveDrawerItem(drawerItemModel: drawerItemModel);
  }
}

