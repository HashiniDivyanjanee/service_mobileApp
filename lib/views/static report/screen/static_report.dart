import 'package:flutter/material.dart';
import 'package:freideapos_mobile/viewmodels/reports/static_report_view_model.dart';
import 'package:freideapos_mobile/views/common/widgets/appbar_widget.dart';
import 'package:freideapos_mobile/views/static%20report/widget/user_card_widget.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class StaticReport extends StatefulWidget {
  const StaticReport({super.key});

  @override
  State<StaticReport> createState() => _StaticReportState();
}

class _StaticReportState extends State<StaticReport> {
  @override
  void initState() {
    super.initState();
    final viewModel = Provider.of<StaticReportViewModel>(
      context,
      listen: false,
    );
    final today = DateFormat('MM-dd-yyyy').format(DateTime.now());
    viewModel.fetchStaticReportDetails(today);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StaticReportViewModel>(
      builder: (context, viewModel, _) {
        if (viewModel.staticUserReport.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return Scaffold(
          appBar: AppBarWidget(text: 'Static Report'),
          body: Padding(
            padding: const EdgeInsets.only(left: 22, right: 22, top: 10),
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.staticUserReport.length,
                    itemBuilder: (context, index) {
                      final report = viewModel.staticUserReport[index];
                      return UserCardWidget(
                        title: report.uid,
                        value: report.working_hours,
                        subtitle1: 'Sales Rs:',
                        subtitle2: 'Return Rs:',
                        value1: report.sale_value,
                        value2: report.return_value,
                        icon: Icons.person_3_sharp,
                        colors: Colors.green,
                        subtitle3: 'Number of Sales',
                        subtitle4: 'Number of Returns',
                        value3: report.sale_count.toDouble(),
                        value4: report.return_count.toDouble(),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
