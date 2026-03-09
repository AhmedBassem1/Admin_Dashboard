import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/income_section.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/my_card_and_transaction_history_section.dart';

import 'all_expenses.dart';
import 'custom_drawer.dart';
import 'dashboard_mobile_layout_widget.dart';
import 'quick_invoice.dart';

class DashboardTabletLayoutWidget extends StatelessWidget {
  const DashboardTabletLayoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
            flex:1,
            child: CustomDrawer()),
        const SizedBox(width: 32,),
        const Expanded(
            flex: 2,
            child: DashboardMobileLayoutWidget()),
      ],
    );
  }
}

