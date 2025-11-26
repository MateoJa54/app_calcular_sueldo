// lib/presentation/viewmodels/employee_viewmodel.dart
import 'package:flutter/material.dart';

import '../../domain/entities/employee.dart';
import '../../domain/entities/result_employee.dart';
import '../../domain/usescases/compute_bonus.dart';

class EmployeeViewmodel extends ChangeNotifier {
  final CalculateBonusUseCase _calculateBonusUseCase;

  EmployeeViewmodel(this._calculateBonusUseCase);

  ResultEmployee? _resultEmployee;
  ResultEmployee? get resultEmployee => _resultEmployee;
  bool get hasResult => _resultEmployee != null;

  ResultEmployee calculateBonus(double salary, double yearsOfExperience) {
    final employee = Employee(
      salary: salary,
      yearsOfExperience: yearsOfExperience,
    );

    _resultEmployee = _calculateBonusUseCase.execute(employee);
    notifyListeners();
    return _resultEmployee!;
  }

  void clearResult() {
    _resultEmployee = null;
    notifyListeners();
  }
}
