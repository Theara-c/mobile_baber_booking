import 'package:baber_zin_app/data/sample.dart';
import 'package:baber_zin_app/models/customer.dart';
import 'package:baber_zin_app/models/employee.dart';
import 'package:baber_zin_app/services/customer_service.dart';
import 'employee_service.dart';
import 'booking_service.dart';
import 'shop_service.dart';
const String currentCustomerId = 'P1';
class AppServices {
  late final ShopService shopService;
  late final EmployeeService employeeService;
  late final BookingService bookingService;
  late final CustomerService customerService ;
  AppServices() {
    // create e shop ser
    shopService = ShopService(shops: Sample.sampleShops);
    customerService = CustomerService(customers: []);
    customerService.customers.add(Customer(id: "P1", name: "Ly Sophearak"));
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
      customerService: customerService,
    );
    // cre cus
    
  }
}
final appServices = AppServices();