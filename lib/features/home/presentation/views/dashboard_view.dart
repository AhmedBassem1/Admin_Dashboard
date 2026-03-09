import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/adaptive_layout_widget.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/dashboard_desktop_layout_widget.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/dashboard_mobile_layout_widget.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/dashboard_tablet_layout_widget.dart';

import '../../../../core/utils/size_config.dart';
import 'widgets/custom_drawer.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return  Scaffold(
      key: scaffoldKey,
      appBar: MediaQuery.sizeOf(context).width < SizeConfig.tablet
          ? AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFAFAFA),
        leading: IconButton(
            onPressed: () {
              scaffoldKey.currentState!.openDrawer();
            },
            icon: const Icon(Icons.menu)),
      )
          : null,
      backgroundColor: Color(0xffF7F9FA),
      drawer: MediaQuery.sizeOf(context).width < SizeConfig.tablet
          ? const CustomDrawer()
          : null,
      body: AdaptiveLayout(
          mobileLayout: (context) => const DashboardMobileLayoutWidget(),
          tabletLayout: (context) => const DashboardTabletLayoutWidget(),
          desktopLayout: (context) => const DashboardDesktopLayoutWidget()),
    );
  }
}
