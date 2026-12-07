import 'package:barber_app/models/Employee.dart';

import '../models/booking.dart';
import '../models/shop.dart';
import 'CustomerService.dart';
import 'ShopService.dart';

class BookingService {
  final CustomerService customerService;
  final ShopService shopService;
  final List<Booking> bookings;

  BookingService({
    required this.customerService,
    required this.shopService,
    List<Booking>? bookings,
  }) : bookings = bookings ?? [];

  Booking? createBooking({
    required String customerId,
    required String shopId,
    required String employeeServiceId,
    required DateTime startDate,
    String? employeeId,
  }) {
    // Check customer
    var customer = customerService.getCustomerById(customerId);

    if (customer == null) {
      return null;
    }

    // Check shop
    var shop = shopService.getShopById(shopId);

    if (shop == null) {
      return null;
    }

    // Check service belongs to this shop
    var selectedServices = shop.services.where(
      (service) => service.id == employeeServiceId,
    );

    if (selectedServices.isEmpty) {
      return null;
    }

    var service = selectedServices.first;

    // Calculate end time
    DateTime endDate = startDate.add(service.duration);

    // Check same-day appointment
    // if (startDate.year != endDate.year ||
    //     startDate.month != endDate.month ||
    //     startDate.day != endDate.day) {
    //   return null;
    // }

    // Check shop opening hours
    if (!_isWithinShopHours(shop, startDate, endDate)) {
      return null;
    }

    Employee? employee;

    if (employeeId != null) {
      employee = _findEmployee(shop, employeeId);
    }

    if (employee == null) {
      return null;
    }

    if (!_isEmployeeAvailable(employee, startDate, endDate)) {
      return null;
    }

    double totalFee = service.price;
    double bookingFee = totalFee * Booking.feeRate;

    var booking = Booking(
      id: 'B${bookings.length + 1}',
      customerId: customerId,
      shopId: shopId,
      employeeId: employee.id,
      employeeServiceId: employeeServiceId,
      totalFee: totalFee,
      bookingFee: bookingFee,
      status: BookingStatus.confirmed,
      startDate: startDate,
      endDate: endDate,
    );

    bookings.add(booking);

    return booking;
  }

  bool cancelBooking({required String customerId, required String bookingId}) {
    // find customer and booking are exiting or not
    int indexOfBooking = -1;

    indexOfBooking = bookings.indexWhere((b) => b.id == bookingId);
    if (indexOfBooking == -1) return false;
    // does this booking is belong to that customer id
    Booking oldBooking = bookings[indexOfBooking];
    if (oldBooking.customerId != customerId) {
      return false;
    }
    if (oldBooking.status != BookingStatus.completed) return false;
    Booking cancelBookingRecord = Booking(
      customerId: customerId,
      shopId: oldBooking.shopId,
      employeeServiceId: oldBooking.employeeServiceId,
      bookingFee: oldBooking.bookingFee,
      totalFee: oldBooking.totalFee,
      status: BookingStatus.cancelled,
      startDate: oldBooking.startDate,
      endDate: oldBooking.endDate,
    );
    bookings[indexOfBooking] = cancelBookingRecord;

    return true;
  }

  Booking? updateBooking({
    required String bookingId,
    required String customerId,
    required String employeeServiceId,
    required String employeeId,
    required DateTime startDate,
  }) {
    int index = bookings.indexWhere((booking) => booking.id == bookingId);

    if (index == -1) {
      return null;
    }

    var oldBooking = bookings[index];

    if (oldBooking.customerId != customerId) {
      return null;
    }

    if (oldBooking.status != BookingStatus.completed &&
        oldBooking.status != BookingStatus.cancelled) {
      return null;
    }

    var shop = shopService.getShopById(oldBooking.shopId);

    if (shop == null) {
      return null;
    }

    var selectedServices = shop.services.where(
      (service) => service.id == employeeServiceId,
    );

    if (selectedServices.isEmpty) {
      return null;
    }

    var service = selectedServices.first;

    var employee = _findEmployee(shop, employeeId);

    if (employee == null) {
      return null;
    }

    DateTime endDate = startDate.add(service.duration);
  // only allow for same day
    // if (startDate.year != endDate.year ||
    //     startDate.month != endDate.month ||
    //     startDate.day != endDate.day) {
    //   return null;
    // }

    if (!_isWithinShopHours(shop, startDate, endDate)) {
      return null;
    }

    if (!_isEmployeeAvailable(
      employee,
      startDate,
      endDate,
    )) {
      return null;
    }

    double totalFee = service.price;
    double bookingFee = totalFee * Booking.feeRate;

    var updatedBooking = Booking(
      id: oldBooking.id,
      customerId: oldBooking.customerId,
      shopId: oldBooking.shopId,
      employeeId: employee.id,
      employeeServiceId: employeeServiceId,
      totalFee: totalFee,
      bookingFee: bookingFee,
      status: BookingStatus.confirmed,
      startDate: startDate,
      endDate: endDate,
    );

    bookings[index] = updatedBooking;

    return updatedBooking;
  }

  //check open and close time
  bool _isWithinShopHours(Shop shop, DateTime startDate, DateTime endDate) {
    DateTime shopOpen = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      shop.openHour,
    );

    DateTime shopClose = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      shop.closeHour,
    );

    return !startDate.isBefore(shopOpen) && !endDate.isAfter(shopClose);
  }

  Employee? _findEmployee(Shop shop, String employeeId) {
    for (final employee in shop.employees) {
      if (employee.id == employeeId) {
        return employee;
      }
    }
    return null;
  }

  bool _isEmployeeAvailable(
    Employee employee,
    DateTime startDate,
    DateTime endDate,
  ) {
    if (!employee.isAvailable) {
      return false;
    }

    DateTime workStart = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      employee.workStartHour,
    );

    DateTime workEnd = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
      employee.workEndHour,
    );

    if (startDate.isBefore(workStart) || endDate.isAfter(workEnd)) {
      return false;
    }

    return !_hasBookingConflict(employee.id, startDate, endDate);
  }

  bool _hasBookingConflict(
    String employeeId,
    DateTime startDate,
    DateTime endDate,
  ) {
    for (var booking in bookings) {
      if (booking.employeeId != employeeId) continue;
      bool isOverlapping =
          startDate.isBefore(booking.endDate) &&
          endDate.isAfter(booking.startDate);

      if (isOverlapping) {
        return true;
      }
    }

    return false;
  }
}
