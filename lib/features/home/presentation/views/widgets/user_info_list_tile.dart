import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:response_dashboard/core/utils/app_style.dart';
import 'package:response_dashboard/features/home/model/user_info_model.dart';

class UserInfoListTile extends StatelessWidget {
  const UserInfoListTile({super.key, required this.userInfoModel, });
  final UserInfoModel userInfoModel;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xffFAFAFA),
      elevation: 0,
      child: ListTile(
        leading: SvgPicture.asset(userInfoModel.image),
        title: Text(userInfoModel.title,style: AppStyles.styleSemiBold16(context).copyWith(color: Color(0xff064061)),),
          subtitle: Text(userInfoModel.subTitle,style: AppStyles.styleRegular12(context).copyWith(color: Color(0xffAAAAAA)),),
      ),
    );
  }
}