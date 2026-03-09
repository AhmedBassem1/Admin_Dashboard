import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/user_info_list_tile.dart';

import '../../../../../core/utils/app_images.dart';
import '../../../model/user_info_model.dart';

class LatestTransactionItemList extends StatefulWidget {
  const LatestTransactionItemList({super.key});

  @override
  State<LatestTransactionItemList> createState() => _LatestTransactionItemListState();
}

class _LatestTransactionItemListState extends State<LatestTransactionItemList> {
  final List<UserInfoModel> item=[
    UserInfoModel(image: Assets.assetsImagesFrame, title: 'Lekan Okeowo', subTitle: 'demo@gmail.com'),
    UserInfoModel(image: Assets.assetsImagesFrame, title: 'Lekan Okeowo', subTitle: 'demo@gmail.com'),
    UserInfoModel(image: Assets.assetsImagesFrame, title: 'Lekan Okeowo', subTitle: 'demo@gmail.com'),
    UserInfoModel(image: Assets.assetsImagesFrame, title: 'Lekan Okeowo', subTitle: 'demo@gmail.com'),

  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: item.map((e)=> IntrinsicWidth(child: UserInfoListTile(userInfoModel: e))).toList(),
      ),
    );
  }
}