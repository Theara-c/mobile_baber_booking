import 'package:baber_zin_app/models/employee.dart';

import 'menu_item.dart';
class Shop {
  final String shopId;
  final String name;
  final int openHour;
  final int closeHour;
  final String address;
  final List<Employee> employees;
  final List<MenuItem> menuItems;
  Shop({
    required this.shopId,
    required this.name,
    required this.openHour,
    required this.closeHour,
    required this.address,
    List<Employee>? employees,
    List<MenuItem>? menuItems,
  })  :           
        employees = employees ?? [],
        menuItems = menuItems ?? [];

}