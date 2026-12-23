import '../models/customer.dart';
class CustomerService {
  final List<Customer> customers;
  CustomerService({
    required this.customers,
  });
  List<Customer> getAllCustomers() {
    return List.unmodifiable(customers);
  }
  Customer? getCustomerById(String customerId) {
    for (var customer in customers) {
      if (customer.id == customerId) {
        return customer;
      }
    }

    return null;
  }
}
