import 'package:baber_zin_app/data/sample.dart';
import 'package:baber_zin_app/models/employee.dart';
import 'package:baber_zin_app/services/customer_service.dart';
import 'shop_service.dart';
import 'employee_service.dart';
import 'booking_service.dart';
const String curCusId = 'r1';
class AppServices {
  late final ShopService shopService;
  late final EmployeeService employeeService;
  late final BookingService bookingService;
  late final CustomerService customerService ;
  AppServices() {
    // create e shop ser
    shopService = ShopService(shops: Sample.sampleShops);
    // get employee from all shp
    final List<Employee> employees = [];
    for (final shop in Sample.sampleShops) {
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
    // cre cus
    customerService = CustomerService(customers: Sample.customers);
  }
}
final appServices = AppServices();