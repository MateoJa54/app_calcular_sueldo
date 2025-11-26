import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'presentation/viewmodels/employee_viewmodel.dart';
import 'presentation/viewmodels/employee_history_viewmodel.dart';
import 'domain/usescases/compute_bonus.dart';
import 'presentation/routes/app_routes.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => EmployeeViewmodel(CalculateBonusUseCase()),
        ),
        ChangeNotifierProvider(
          create: (_) => EmployeeHistoryViewmodel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bonus Employee',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}
