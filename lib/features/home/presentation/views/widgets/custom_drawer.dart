import 'package:flutter/material.dart';
import 'package:response_dashboard/core/utils/app_images.dart';
import 'package:response_dashboard/features/home/model/drawer_item_model.dart';
import 'package:response_dashboard/features/home/model/user_info_model.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/drawer_item.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/drawer_item_list_view.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/in_active_and_active_drawer_item.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/user_info_list_tile.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * .7,
      color: const Color.fromRGBO(255, 255, 255, 1),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: UserInfoListTile(
              userInfoModel: UserInfoModel(image: Assets.assetsImagesFrame, title: 'Lekan Okeowo', subTitle: 'demo@gmail.com'),
               ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 8,)),
          DrawerItemListView(),
          SliverToBoxAdapter(child: SizedBox(height: 28,)),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                Expanded(child: SizedBox()),
                InActiveDrawerItem(drawerItemModel: DrawerItemModel(image: Assets.assetsImagesSetting2, title: 'Setting system')),
                InActiveDrawerItem(drawerItemModel: DrawerItemModel(image: Assets.assetsImagesLogout , title: 'Logout account')),
                SizedBox(height: 48,),
              ],
            ),
          )
        ],
      ),
    );
  }
}





