import '../models/employee.dart';
class EmployeeService {
  final List<Employee> employees;
  EmployeeService({required this.employees});
  List<Employee> getEmployeesByShop(String shopId) {
    return employees.where((e) => e.shopId == shopId).toList();
  }
  Employee? getEmployeeById(String employeeId) {
    for (final employee in employees) {
      if (employee.id == employeeId) {
        return employee;
      }
    }
    return null;
  }
  bool isWorkingAt(Employee employee, int hour) {
    return hour >= employee.workStartHour && hour < employee.workEndHour;
  }
  bool canTakeBookingAt(Employee employee, int hour) {
    return employee.isAvailable && isWorkingAt(employee, hour);
  }
}