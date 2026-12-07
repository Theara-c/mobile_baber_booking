import '../models/customer.dart';
class CustomerService {
  final List<Customer> customers;
  CustomerService({
    required this.customers,
  });
  // teanh all user
  List<Customer> getAllCustomers() {
    return customers;
  }
  // teanh customer by id  
  Customer? getCustomerById(String customerId) {
    for (var customer in customers) {
      if (customer.id == customerId) {
        return customer;
      }
    }
    return null;
  }
}