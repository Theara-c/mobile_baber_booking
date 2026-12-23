// lib/models/employee.dart

class Employee {
  final String id;
  final String name;
  final String shopId;
  final String specialization;
  final int workStartHour;
  final int workEndHour;
  final bool isAvailable;
  const Employee({
    required this.id,
    required this.name,
    required this.shopId,
    required this.specialization,
    required this.workStartHour,
    required this.workEndHour,
    this.isAvailable = true,
  });
}