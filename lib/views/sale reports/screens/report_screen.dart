// import 'package:flutter/material.dart';
// import 'package:freideapos_mobile/viewmodels/reports/report_view_model.dart';
// import 'package:freideapos_mobile/views/common/widgets/appbar_widget.dart';
// import 'package:freideapos_mobile/views/dashboard/widgets/dashboard_card.dart';
// import 'package:freideapos_mobile/views/sale%20reports/widgets/dropdown_buttton.dart';
// import 'package:provider/provider.dart';

// class ReportScreen extends StatefulWidget {
//   ReportScreen({super.key});

//   @override
//   State<ReportScreen> createState() => _ReportScreenState();
// }

// class _ReportScreenState extends State<ReportScreen> {
//   List<String> items = ["Daily", "Weekly", "Monthly", "Yearly"];
//   String selectedValue = "Daily";

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ReportViewModel>(
//         context,
//         listen: false,
//       ).loadReport(selectedValue);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ReportViewModel>(
//       builder: (context, viewModel, _) {
//         return Scaffold(
//           appBar: AppBarWidget(text: 'Reports'),
//           body: SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.only(left: 35, right: 35, top: 35),
//               child: Column(
//                 children: [
//                   DropdownButttonWidget(
//                     items: items,
//                     selectedValue: selectedValue,
//                     onChanged: (value) {
//                       setState(() {
//                         selectedValue = value!;
//                       });
//                       viewModel.loadReport(selectedValue);
//                     },
//                   ),
//                   SizedBox(height: 20),
//                   if (viewModel.isLoading)
//                     CircularProgressIndicator()
//                   else if (viewModel.summary == null)
//                     Text("No Data Available")
//                   else ...[
//                     Dashboard_Card(
//                       title: 'Sales Summary',
//                       value: viewModel.summary!.totalSale,
//                       subtitle1: '${selectedValue} Sales',
//                       subtitle2: 'Invoice',
//                       value1: viewModel.summary!.salesCount,
//                       value2: 5000,
//                       icon: Icons.inventory_outlined,
//                       colors: Colors.green,
//                     ),
//                     SizedBox(height: 20),
//                     Dashboard_Card(
//                       title: 'Return Summary',
//                       value: viewModel.summary!.totalReturn,
//                       subtitle1: '${selectedValue} Return',
//                       subtitle2: 'Invoice',
//                       value1: viewModel.summary!.returnCount,
//                       value2: 2300,
//                       icon: Icons.replay_outlined,
//                       colors: Colors.red,
//                     ),
//                     SizedBox(height: 20),
//                     Dashboard_Card(
//                       title: 'GRN Summary',
//                       value: viewModel.summary!.totalGrn,
//                       subtitle1: '${selectedValue} GRN',
//                       subtitle2: 'Invoice',
//                       value1: viewModel.summary!.grnCount,
//                       value2: 8500,
//                       icon: Icons.published_with_changes_sharp,
//                       colors: Colors.blue,
//                     ),
//                     SizedBox(height: 20),
//                     // Dashboard_Card(
//                     //   title: 'Active Time Summary',
//                     //   value: viewModel.summary!.totalGrn,
//                     //   subtitle1: 'Total Sales',
//                     //   subtitle2: 'Total Return',
//                     //   subtitle3: 'Total ',
//                     //   value1: viewModel.summary!.grnCount,
//                     //   value2: 8500,
//                     //   value3: 8500,
//                     //   icon: Icons.timer_outlined,
//                     //   colors: const Color.fromARGB(255, 3, 99, 116),
//                     // ),
//                     SizedBox(height: 50),
//                   ],
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/utils/comparison_utils.dart';
import 'package:freideapos_mobile/viewmodels/reports/report_view_model.dart';
import 'package:provider/provider.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String _selectedDuration = 'Weekly';
  final List<String> _durations = ['Daily', 'Weekly', 'Monthly', 'Yearly'];

  @override
  void initState() {
    super.initState();
    Provider.of<ReportViewModel>(
      context,
      listen: false,
    ).loadReport(_selectedDuration);
  }

  void _onDurationChanged(String? newValue) {
    if (newValue != null) {
      setState(() {
        _selectedDuration = newValue;
      });
      Provider.of<ReportViewModel>(context, listen: false).loadReport(newValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Report")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Dropdown Combo Box
          Padding(
            padding: const EdgeInsets.only(top: 20, left: 20),
            child: DropdownButton<String>(
              value: _selectedDuration,
              onChanged: _onDurationChanged,
              items:
                  _durations.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
            ),
          ),
          Expanded(
            child: Consumer<ReportViewModel>(
              builder: (context, viewModel, _) {
                if (viewModel.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final current = viewModel.currentSummary;
                final previous = viewModel.previousSummary;

                if (current == null || previous == null) {
                  return const Center(child: Text("No data"));
                }

                return Padding(
                  padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ComparisonUtils.buildComparison(
                          current: current.totalSale,
                          previous: previous.totalSale,
                          title: 'DAILY SALES',
                          todayValue: 0,
                          yesterdayValue: 0,
                          subtitle1: 'Number of Sales',
                          value1: 0,
                          icon: Icons.inventory_outlined,
                          colors: Colors.green,
                          currentCount: current.salesCount.toInt(),
                          previousCount: previous.salesCount.toInt(),
                        ),
                        const SizedBox(height: 10),
                        ComparisonUtils.buildComparison(
                          current: current.totalReturn,
                          previous: previous.totalReturn,
                          title: 'DAILY RETURNS',
                          todayValue: 0,
                          yesterdayValue: 0,
                          subtitle1: 'Number of Returns',
                          value1: 0,
                          icon: Icons.replay_outlined,
                          colors: Colors.red,
                          currentCount: current.returnCount.toInt(),
                          previousCount: previous.returnCount.toInt(),
                        ),
                        const SizedBox(height: 10),
                        ComparisonUtils.buildComparison(
                          current: current.totalGrn,
                          previous: previous.totalGrn,
                          title: 'DAILY PURCHASES',
                          todayValue: 0,
                          yesterdayValue: 0,
                          subtitle1: 'Number of Purchases',
                          value1: 0,
                          icon: Icons.published_with_changes_sharp,
                          colors: Colors.blue,
                          currentCount: current.grnCount.toInt(),
                          previousCount: previous.grnCount.toInt(),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
