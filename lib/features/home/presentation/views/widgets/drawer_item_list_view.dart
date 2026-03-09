import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/model/drawer_item_model.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/drawer_item.dart';

import '../../../../../core/utils/app_images.dart';


class DrawerItemListView extends StatefulWidget {
  const DrawerItemListView({
    super.key,
  });



  @override
  State<DrawerItemListView> createState() => _DrawerItemListViewState();
}

class _DrawerItemListViewState extends State<DrawerItemListView> {

  final List<DrawerItemModel> items =[
    DrawerItemModel(image: Assets.assetsImagesCategory2, title: 'Dashboard'),
    DrawerItemModel(image: Assets.assetsImagesConvertCard, title: 'My Transaction'),
    DrawerItemModel(image: Assets.assetsImagesGraph, title: 'Statistics'),
    DrawerItemModel(image: Assets.assetsImagesWallet2, title: 'Wallet Account'),
    DrawerItemModel(image: Assets.assetsImagesChart2, title: 'My Investments'),

  ];
  int activeIndex =0;


  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount:  items.length,
      itemBuilder: (context,index){
        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: GestureDetector(
              onTap: (){
                setState(() {
                  if(activeIndex != index){
                    activeIndex = index;
                    print(activeIndex);
                  }
                });
              },
              child: DrawerItem(drawerItemModel:items[index], isActive: activeIndex == index,)),
        );
      },
    );
  }
}
