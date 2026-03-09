import 'package:response_dashboard/features/home/presentation/views/widgets/dashboard_desktop_layout_widget.dart';

class TransactionModel {
  final String title, date, amount;
  final bool isWithdrawal;

  const TransactionModel(
      {required this.title,
        required this.date,
        required this.amount,
        required this.isWithdrawal});
}