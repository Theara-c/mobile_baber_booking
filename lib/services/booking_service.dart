


import 'package:baber_zin_app/models/booking.dart';
import 'package:baber_zin_app/models/employee.dart';
import 'package:baber_zin_app/models/menu_item.dart';
import 'package:baber_zin_app/models/shop.dart';
import 'package:baber_zin_app/services/app_service.dart';
import 'package:baber_zin_app/services/customer_service.dart';
import 'package:baber_zin_app/services/shop_service.dart';

class BookingService {
  final CustomerService customerService;
  final ShopService shopService;
  final List<Booking> bookings;

  BookingService({
    required this.customerService,
    required this.shopService,
    List<Booking>? bookings,
  }) : bookings = bookings ?? [];

  // Get all bookings belonging to one customer
  List<Booking> getBookingsByCustomer(String customerId) {
    return bookings
        .where((booking) => booking.customerId == customerId)
        .toList();
  }


  // Get time slots that fit the shop, employee, service and existing bookings.
  List<TimeSlot> getAvailableTimeSlots({
    required String shopId,
    required String employeeId,
    required String employeeServiceId,
    required DateTime bookingDate,
    String? excludeBookingId,
  }) {
    final shop = appServices.shopService.getShopById(shopId);
    if (shop == null) return [];

    final employee = _findEmployee(shop, employeeId);
    if (employee == null) return [];

    MenuItem? selectedService;
    for (final item in shop.menuItems) {
      if (item.id == employeeServiceId) {
        selectedService = item;
        break;
      }
    }
    if (selectedService == null) return [];

    final availableSlots = <TimeSlot>[];
    for (final slot in TimeSlot.values) {
      final start = DateTime(
        bookingDate.year,
        bookingDate.month,
        bookingDate.day,
        slot.hour,
      );
      final end = start.add(selectedService.duration);

      if (start.isBefore(DateTime.now())) continue;
      if (!_isWithinShopHours(shop, start, end)) continue;
      if (!_isEmployeeAvailable(
        employee,
        start,
        end,
        excludeBookingId: excludeBookingId,
      )) continue;

      availableSlots.add(slot);
    }

    return availableSlots;
  }

  // Build a temporary booking for displaying the payment breakdown.
  Booking createBookingPreview({
    required String customerId,
    required String shopId,
    required String employeeServiceId,
    required DateTime bookingDate,
    required TimeSlot timeSlot,
  }) {
    final service = appServices.shopService.getMenuItemById(employeeServiceId)!;
    final start = DateTime(
      bookingDate.year,
      bookingDate.month,
      bookingDate.day,
      timeSlot.hour,
    );

    return Booking(
      id: 'preview',
      customerId: customerId,
      shopId: shopId,
      menuItemId: service.id,
      totalFee: service.price,
      status: BookingStatus.confirmed,
      bookingDate: bookingDate,
      timeSlot: timeSlot,
      endDate: start.add(service.duration),
    );
  }

  // 1. Create booking
  Booking? createBooking({
    required String customerId,
    required String shopId,
    required String employeeServiceId,
    required String employeeId,
    required DateTime bookingDate,
    required TimeSlot timeSlot,
  }) {
    // Check customer
    var customer = customerService.getCustomerById(customerId);
    if (customer == null) return null;

    // Check shop
    var shop = appServices.shopService.getShopById(shopId);
    if (shop == null) return null;

    // Find customer-selected service
    var selectedServices = shop.menuItems.where(
      (service) => service.id == employeeServiceId,
    );

    if (selectedServices.isEmpty) return null;

    var service = selectedServices.first;

    // Find customer-selected employee
    var employee = _findEmployee(shop, employeeId);
    if (employee == null) return null;

    // Generate start time
    DateTime startDate = DateTime(
      bookingDate.year,
      bookingDate.month,
      bookingDate.day,
      timeSlot.hour,
    );

    // Calculate end time
    DateTime endDate = startDate.add(service.duration);

    // Check same-day appointment
    if (startDate.year != endDate.year ||
        startDate.month != endDate.month ||
        startDate.day != endDate.day) {
      return null;
    }

    // Check shop opening hours
    if (!_isWithinShopHours(shop, startDate, endDate)) {
      return null;
    }

    // Check employee availability
    if (!_isEmployeeAvailable(employee, startDate, endDate)) {
      return null;
    }

    // Calculate total fee
    double totalFee = service.price;

    // Create booking
    var booking = Booking(
      customerId: customerId,
      shopId: shopId,
      employeeId: employee.id,
      menuItemId: service.id,
      totalFee: totalFee,
      status: BookingStatus.pending,
      bookingDate: bookingDate,
      timeSlot: timeSlot,
      endDate: endDate,
    );
    print(booking);

    bookings.add(booking);

    return booking;
  }

  // 2. Cancel booking
  bool cancelBooking({
    required String customerId,
    required String bookingId,
  }) {
    int index = bookings.indexWhere(
      (booking) => booking.id == bookingId,
    );

    if (index == -1) return false;

    var oldBooking = bookings[index];

    // Check booking belongs to customer
    if (oldBooking.customerId != customerId) return false;

    // Only confirmed bookings can be cancelled
    if (oldBooking.status != BookingStatus.confirmed &&
        oldBooking.status != BookingStatus.pending) {
      return false;
    }

    var cancelledBooking = Booking(
      id: oldBooking.id,
      customerId: oldBooking.customerId,
      shopId: oldBooking.shopId,
      employeeId: oldBooking.employeeId,
      menuItemId: oldBooking.menuItemId,
      totalFee: oldBooking.totalFee,
      status: BookingStatus.cancelled,
      bookingDate: oldBooking.bookingDate,
      timeSlot: oldBooking.timeSlot,
      endDate: oldBooking.endDate,
    );

    bookings[index] = cancelledBooking;

    return true;
  }

  // 3. Update booking
  Booking? updateBooking({
    required String bookingId,
    required String customerId,
    required String employeeServiceId,
    required String employeeId,
    required DateTime bookingDate,
    required TimeSlot timeSlot,
  }) {
    int index = bookings.indexWhere(
      (booking) => booking.id == bookingId,
    );

    if (index == -1) return null;

    var oldBooking = bookings[index];

    // Check booking belongs to customer
    if (oldBooking.customerId != customerId) return null;

    // Only confirmed bookings can be updated
    if (oldBooking.status != BookingStatus.confirmed) return null;

    // Find original shop
    var shop = appServices.shopService.getShopById(oldBooking.shopId);
    if (shop == null) return null;

    // Find customer-selected service
    var selectedServices = shop.menuItems.where(
      (service) => service.id == employeeServiceId,
    );

    if (selectedServices.isEmpty) return null;

    var service = selectedServices.first;

    // Find customer-selected employee
    var employee = _findEmployee(shop, employeeId);
    if (employee == null) return null;

    // Generate new start time
    DateTime startDate = DateTime(
      bookingDate.year,
      bookingDate.month,
      bookingDate.day,
      timeSlot.hour,
    );

    // Calculate new end time
    DateTime endDate = startDate.add(service.duration);

    // Check same-day appointment
    if (startDate.year != endDate.year ||
        startDate.month != endDate.month ||
        startDate.day != endDate.day) {
      return null;
    }

    // Check shop opening hours
    if (!_isWithinShopHours(shop, startDate, endDate)) {
      return null;
    }

    // Check employee availability
    // Ignore current booking during conflict checking
    if (!_isEmployeeAvailable(
      employee,
      startDate,
      endDate,
      excludeBookingId: oldBooking.id,
    )) {
      return null;
    }

    // Create updated booking
    var updatedBooking = Booking(
      id: oldBooking.id,
      customerId: oldBooking.customerId,
      shopId: oldBooking.shopId,
      employeeId: employee.id,
      menuItemId: service.id,
      // Keep the original price when the service is unchanged, so the
      // booking fee the customer already paid is not charged again.
      totalFee: oldBooking.menuItemId == service.id
          ? oldBooking.totalFee
          : service.price,
      status: oldBooking.status,
      bookingDate: bookingDate,
      timeSlot: timeSlot,
      endDate: endDate,
    );

    bookings[index] = updatedBooking;

    return updatedBooking;
  }

  // 5. Confirm the booking fee was paid (pending -> confirmed)
  Booking? confirmPayment({
    required String customerId,
    required String bookingId,
  }) {
    final index = bookings.indexWhere((booking) => booking.id == bookingId);
    if (index == -1) return null;

    final oldBooking = bookings[index];
    if (oldBooking.customerId != customerId) return null;
    if (oldBooking.status != BookingStatus.pending) return null;

    final paidBooking = Booking(
      id: oldBooking.id,
      customerId: oldBooking.customerId,
      shopId: oldBooking.shopId,
      employeeId: oldBooking.employeeId,
      menuItemId: oldBooking.menuItemId,
      totalFee: oldBooking.totalFee,
      status: BookingStatus.confirmed,
      bookingDate: oldBooking.bookingDate,
      timeSlot: oldBooking.timeSlot,
      endDate: oldBooking.endDate,
    );

    bookings[index] = paidBooking;
    return paidBooking;
  }

  // 4. Check shop opening and closing time
  bool _isWithinShopHours(
    Shop shop,
    DateTime startDate,
    DateTime endDate,
  ) {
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

    return !startDate.isBefore(shopOpen) &&
        !endDate.isAfter(shopClose);
  }

  // 5. Find employee by ID
  Employee? _findEmployee(Shop shop, String employeeId) {
    for (final employee in shop.employees) {
      if (employee.id == employeeId) {
        return employee;
      }
    }

    return null;
  }

  // 6. Check employee availability and working hours
  bool _isEmployeeAvailable(
    Employee employee,
    DateTime startDate,
    DateTime endDate, {
    String? excludeBookingId,
  }) {
    if (!employee.isAvailable) return false;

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

    if (startDate.isBefore(workStart) ||
        endDate.isAfter(workEnd)) {
      return false;
    }

    return !_hasBookingConflict(
      employee.id,
      startDate,
      endDate,
      excludeBookingId: excludeBookingId,
    );
  }

  // 7. Check overlapping bookings
  bool _hasBookingConflict(
    String employeeId,
    DateTime startDate,
    DateTime endDate, {
    String? excludeBookingId,
  }) {
    for (var booking in bookings) {
      // Ignore cancelled bookings
      if (booking.status == BookingStatus.cancelled) continue;

      // Ignore booking being updated
      if (booking.id == excludeBookingId) continue;

      // Check employee
      if (booking.employeeId != employeeId) continue;

      // Check overlapping time
      bool isOverlapping =
          startDate.isBefore(booking.endDate) &&
          endDate.isAfter(booking.startDate);

      if (isOverlapping) return true;
    }

    return false;
  }
}
