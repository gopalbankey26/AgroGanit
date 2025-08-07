import 'package:agro_ganit/widgets/reports_widgets/expense_chart_card.dart';
import 'package:agro_ganit/widgets/reports_widgets/financial_summary_card.dart';
import 'package:agro_ganit/widgets/reports_widgets/income_sources_card.dart';
import 'package:flutter/material.dart';


class OverallPLView extends StatelessWidget {
  const OverallPLView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          FinancialSummaryCard(),
          SizedBox(height: 12),
          IncomeSourcesCard(),
          SizedBox(height: 12),
          ExpenseChartCard(),
        ],
      ),
    );
  }
}