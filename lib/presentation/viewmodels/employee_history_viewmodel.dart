// lib/presentation/viewmodels/employee_history_viewmodel.dart
import 'package:flutter/material.dart';

import '../../domain/entities/employee.dart';
import '../../domain/entities/result_employee.dart';

class EmployeeHistoryEntry {
  final Employee employee;
  final ResultEmployee result;
  final DateTime timestamp;

  EmployeeHistoryEntry({
    required this.employee,
    required this.result,
    required this.timestamp,
  });
}

class EmployeeHistoryViewmodel extends ChangeNotifier {
  final List<EmployeeHistoryEntry> _history = [];

  List<EmployeeHistoryEntry> get history => List.unmodifiable(_history);

  void addEntry(Employee employee, ResultEmployee result) {
    _history.add(
      EmployeeHistoryEntry(
        employee: employee,
        result: result,
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void clearHistory() {
    _history.clear();
    notifyListeners();
  }
}
