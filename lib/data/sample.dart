
import 'package:baber_zin_app/models/customer.dart';

import '../models/shop.dart';
import '../models/employee.dart';
import '../models/menu_item.dart';

class Sample{
static List<Shop> sampleShops = [
  // Shop 1
  Shop(
    shopId: 'shop1',
    name: 'Classic Barber',
    openHour: 9,
    closeHour: 18,
    address: 'Phnom Penh',

    employees: [
      Employee(
        id: 'emp1',
        name: 'Dara',
        shopId: 'shop1',
        specialization: 'Haircut',
        workStartHour: 9,
        workEndHour: 17,
      ),
      Employee(
        id: 'emp2',
        name: 'Sokha',
        shopId: 'shop1',
        specialization: 'Haircut and Beard',
        workStartHour: 10,
        workEndHour: 18,
      ),
    ],

    menuItems: [
      MenuItem(
        id: 'item1',
        name: 'Basic Haircut',
        price: 5.0,
        duration: const Duration(minutes: 30),
      ),
      MenuItem(
        id: 'item2',
        name: 'Haircut and Beard',
        price: 8.0,
        duration: const Duration(minutes: 45),
      ),
    ],
  ),

  // Shop 2
  Shop(
    shopId: 'shop2',
    name: 'Modern Cuts',
    openHour: 10,
    closeHour: 19,
    address: 'Siem Reap',

    employees: [
      Employee(
        id: 'emp3',
        name: 'Vannak',
        shopId: 'shop2',
        specialization: 'Haircut',
        workStartHour: 10,
        workEndHour: 19,
      ),
      Employee(
        id: 'emp4',
        name: 'Rith',
        shopId: 'shop2',
        specialization: 'Hair Styling',
        workStartHour: 11,
        workEndHour: 19,
      ),
    ],

    menuItems: [
      MenuItem(
        id: 'item3',
        name: 'Modern Haircut',
        price: 7.0,
        duration: const Duration(minutes: 30),
      ),
      MenuItem(
        id: 'item4',
        name: 'Hair Styling',
        price: 10.0,
        duration: const Duration(minutes: 45),
      ),
    ],
  ),

  // Shop 3
  Shop(
    shopId: 'shop3',
    name: 'Premium Style',
    openHour: 8,
    closeHour: 20,
    address: 'Battambang',

    employees: [
      Employee(
        id: 'emp5',
        name: 'Sothea',
        shopId: 'shop3',
        specialization: 'Haircut',
        workStartHour: 8,
        workEndHour: 16,
      ),
      Employee(
        id: 'emp6',
        name: 'Pisey',
        shopId: 'shop3',
        specialization: 'Haircut and Beard',
        workStartHour: 12,
        workEndHour: 20,
      ),
    ],

    menuItems: [
      MenuItem(
        id: 'item5',
        name: 'Premium Haircut',
        price: 10.0,
        duration: const Duration(minutes: 30),
      ),
      MenuItem(
        id: 'item6',
        name: 'Full Grooming',
        price: 15.0,
        duration: const Duration(minutes: 60),
      ),
    ],
  ),
];
static final List<Customer> customers = [Customer(id: 'r1', name: 'Ly Sopherak')];
}