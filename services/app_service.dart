import 'package:baber_zin_app/data/sample.dart';
import 'package:baber_zin_app/models/employee.dart';
import 'shop_service.dart';
import 'employee_service.dart';
import 'booking_service.dart';
class AppServices {
  late final ShopService shopService;
  late final EmployeeService employeeService;
  late final BookingService bookingService;
  AppServices() {
    // create e shop ser
    shopService = ShopService(shops: sampleShops);
    // get employee from all shp
    final List<Employee> employees = [];
    for (final shop in sampleShops) {
      employees.addAll(shop.employees);
    }
    // Create employee ser
    employeeService = EmployeeService(employees: employees);
    // Create bok ser
    bookingService = BookingService(
      bookings: [],
      shopService: shopService,
      employeeService: employeeService,
    );
  }
}
final appServices = AppServices();