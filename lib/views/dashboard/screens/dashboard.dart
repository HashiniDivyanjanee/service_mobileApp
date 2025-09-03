import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide DateUtils;
import 'package:freideapos_mobile/core/constants/color_constants.dart';
import 'package:freideapos_mobile/core/utils/date_utils.dart';
import 'package:freideapos_mobile/core/constants/string_constants.dart';
import 'package:freideapos_mobile/models/reports/daily_summary.dart';
import 'package:freideapos_mobile/viewmodels/dashboard/daily_summary_view_model.dart';
import 'package:freideapos_mobile/views/dashboard/widgets/card_widget.dart';
import 'package:freideapos_mobile/views/dashboard/widgets/list_tile.dart';
import 'package:freideapos_mobile/views/notifications/screens/notification_screen.dart';
import 'package:freideapos_mobile/views/sale%20reports/screens/report_screen.dart';
import 'package:freideapos_mobile/views/static%20report/screen/static_report.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final viewModel = Provider.of<DailySummaryViewModel>(
        context,
        listen: false,
      );
      final today = DateFormat('MM-dd-yyyy').format(DateTime.now());
      viewModel.loadSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DailySummaryViewModel>(
      builder: (context, viewModel, child) {
        if (viewModel.isLoading) {
          return Center(child: CircularProgressIndicator());
        }
        final today = viewModel.todaySummary ?? DailySummary.empty();
        final yesterday = viewModel.yesterdaySummary ?? DailySummary.empty();

        // if (summary == null) {
        //   return Center(child: Text('No data available for today.'));
        // }

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: ColorConstants.primaryColor,
            title: Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Column(
                children: [
                  Text(
                    StringConstants.appName,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 236, 236, 236),
                    ),
                  ),
                  Text(
                    DateUtils.getTodayDate(),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 236, 236, 236),
                    ),
                  ),
                ],
              ),
            ),
            toolbarHeight: 130,
          ),
          body: Padding(
            padding: const EdgeInsets.only(left: 30, right: 30, top: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Dashboard_Card_Widget(
                    title: 'DAILY SALES',
                    todayValue: today.totalSale,
                    yesterdayValue: yesterday.totalSale,
                    subtitle1: 'Number of Sales',
                    value1: today.salesCount,
                    icon: Icons.inventory_outlined,
                    colors: Colors.green,
                  ),
                  SizedBox(height: 20),
                  Dashboard_Card_Widget(
                    title: 'DAILY RETURNS',
                    todayValue: today.totalReturn,
                    yesterdayValue: yesterday.totalReturn,
                    subtitle1: 'Number of Returns',
                    value1: today.returnCount,
                    icon: Icons.replay_outlined,
                    colors: Colors.red,
                  ),
                  SizedBox(height: 20),
                  Dashboard_Card_Widget(
                    title: 'DAILY PURCHASES',
                    todayValue: today.totalGrn,
                    yesterdayValue: yesterday.totalGrn,
                    subtitle1: 'Number of GRNs',
                    value1: today.grnCount,
                    icon: Icons.published_with_changes_sharp,
                    colors: Colors.blue,
                  ),
                  SizedBox(height: 20),
                  ListTileDash(
                    title: 'Sales Reports',
                    icon: Icons.bar_chart,
                    callback: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ReportScreen()),
                      );
                    },
                  ),
                  ListTileDash(
                    title: 'Static Reports',
                    icon: Icons.report,
                    callback: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => StaticReport()),
                      );
                    },
                  ),
                  ListTileDash(
                    title: 'Notification',
                    icon: Icons.notifications,
                    callback: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NotificationScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
              border: Border(
                top: BorderSide(
                  color: Colors.brown.withOpacity(0.5),
                  width: 1.0,
                ),
              ),
            ),
            child: BottomNavigationBar(
              backgroundColor: const Color.fromARGB(255, 255, 255, 255),

              selectedItemColor: ColorConstants.secondaryColor,
              type: BottomNavigationBarType.fixed,
              iconSize: 28,
              currentIndex: 1,
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
                BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
                BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
              ],
            ),
          ),
        );
      },
    );
  }
}
