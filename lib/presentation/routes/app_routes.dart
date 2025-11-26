import 'package:app_calcular_sueldo/presentation/views/report_page.dart';
import 'package:flutter/material.dart';
import '../views/result_page.dart';
import '../views/home_page.dart';
import '../views/history_page.dart';

class AppRoutes {
  static const home = '/';
  static const result = '/result';
  static const history = '/history';
  static const report = '/report';

  static Map<String, WidgetBuilder> routes = {
    home: (_) => const HomePage(),
    history: (_) => const HistoryPage(),
    result: (_) => const ResultPage(),
    report: (_) => const ReportPage(),
  };
}
