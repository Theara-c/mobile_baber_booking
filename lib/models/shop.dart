import 'package:barber_app/models/Employee.dart';

import 'EmployeeService.dart';
class Shop {
  final String shopId ;
  final String name;
  final int openHour; // 0-23
  final int closeHour; // 0-23
  final String address;
  final List<Employee> employees; // composition
  final List<EmployeeService> services; // composition

  Shop({
    required this.shopId,
    required this.name,
    required this.openHour,
    required this.closeHour,
    required this.address,
    List<Employee>? employees,
    List<EmployeeService>? services, required String id,
  })  : employees = employees ?? [],
        services = services ?? [];

}