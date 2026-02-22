import 'employee_model.dart';

class EmployeeResponse {
  final List<EmployeeModel> employees;
  final int currentPage;
  final int lastPage;
  final int total;

  EmployeeResponse({
    required this.employees,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  factory EmployeeResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> employeeList = json['data'] ?? [];

    return EmployeeResponse(
      employees:
      employeeList.map((e) => EmployeeModel.fromJson(e)).toList(),
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
    );
  }
}