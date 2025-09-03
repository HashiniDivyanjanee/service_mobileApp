import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';
import 'package:freideapos_mobile/viewmodels/auth/auth_view_model.dart';
import 'package:freideapos_mobile/viewmodels/dashboard/daily_summary_view_model.dart';
import 'package:freideapos_mobile/viewmodels/reports/report_view_model.dart';
import 'package:freideapos_mobile/viewmodels/reports/static_report_view_model.dart';
import 'package:freideapos_mobile/views/auth/screens/login.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => DailySummaryViewModel()),
        ChangeNotifierProvider(create: (_) => ReportViewModel()),
        ChangeNotifierProvider(create: (_) => StaticReportViewModel()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: ColorConstants.backgroundColor,
          primarySwatch: Colors.blue,
        ),
        home: LoginScreen(),
      ),
    );
  }
}
   