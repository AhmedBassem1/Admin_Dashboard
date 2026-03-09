import 'package:flutter/material.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/custom_drawer.dart';
import 'package:response_dashboard/features/home/presentation/views/widgets/quick_invoice.dart';
import 'all_expenses.dart';
import 'income_section.dart';
import 'my_card_and_transaction_history_section.dart';


class DashboardDesktopLayoutWidget extends StatelessWidget {
  const DashboardDesktopLayoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          flex:1,
            child: CustomDrawer()),
        const SizedBox(width: 32,),
        Expanded(
          flex: 3,
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Row(
                  children: [
                    const Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            SizedBox(height: 40,),
                            AllExpenses(),
                            SizedBox(height: 24,),
                            QuickInvoice(),
                          ],
                        )),
                    const SizedBox(width: 32,),
                    Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            const SizedBox(height: 40,),
                            MyCardAndTransactionHistorySection(),
                            SizedBox(
                              height:24 ,
                            ),
                            Expanded(child: IncomeSection())
                          ],
                        )),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}


