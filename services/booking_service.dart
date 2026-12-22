import '../models/booking.dart';
import '../models/employee.dart';
import '../models/menu_item.dart';
import '../models/shop.dart';
import 'employee_service.dart';
import 'shop_service.dart';
class BookingService {
  final List<Booking> bookings;
  final ShopService shopService;
  final EmployeeService employeeService;
  BookingService({
    required this.bookings,
    required this.shopService,
    required this.employeeService,
  });
  List<Booking> getBookingsByCustomer(String customerId) {
    return bookings.where((b) => b.customerId == customerId).toList();
  }
  // available time slots
  List<int> getAvailableHours({
    required String shopId,
    required String employeeId,
    required String menuItemId,
    required DateTime date,
  }) {
    final shop = shopService.getShopById(shopId);
    final employee = employeeService.getEmployeeById(employeeId);
    final item = shopService.getMenuItemById(menuItemId);
    if (shop == null || employee == null || item == null) return [];
    final free = <int>[];
    for (var hour = shop.openHour; hour < shop.closeHour; hour++) {
      if (_canBookAt(shop, employee, item, date, hour)) {
        free.add(hour);
      }
    }
    return free;
  }
  // create ped bk
  Booking? createBooking({
    required String customerId,
    required String shopId,
    required String menuItemId,
    required String employeeId,
    required DateTime bookingDate,
    required TimeSlot timeSlot,
  }) {
    final shop = shopService.getShopById(shopId);
    final employee = employeeService.getEmployeeById(employeeId);
    final item = shopService.getMenuItemById(menuItemId);
    if (shop == null || employee == null || item == null) return null;
    if (!_canBookAt(shop, employee, item, bookingDate, timeSlot.hour)) {
      return null;
    }
    final start = _startOf(bookingDate, timeSlot.hour);
    final end = start.add(item.duration);
    final booking = Booking(
      id: _newId(),
      customerId: customerId,
      shopId: shopId,
      employeeId: employeeId,
      menuItemId: menuItemId,
      totalFee: item.price,
      status: BookingStatus.pending,
      bookingDate: bookingDate,
      timeSlot: timeSlot,
      endDate: end,
    );
    bookings.add(booking);
    return booking;
  }
  // ped to conf
  bool confirmPayment(String bookingId) {
    final index = bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) return false;
    final old = bookings[index];
    if (old.status != BookingStatus.pending) return false;
    bookings[index] = _withStatus(old, BookingStatus.confirmed);
    return true;
  }
 //canceel , case cf or ped
  bool cancelBooking(String bookingId) {
    final index = bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) return false;
    final old = bookings[index];
    if (old.status == BookingStatus.cancelled) return false;
    bookings[index] = _withStatus(old, BookingStatus.cancelled);
    return true;
  }
  // check if canbokkk
  bool _canBookAt(
    Shop shop,
    Employee employee,
    MenuItem item,
    DateTime date,
    int hour,
  ) {
    if (employee.shopId != shop.shopId) return false;
    if (!shopService.isShopOpenAt(shop, hour)) return false;
    if (!employeeService.canTakeBookingAt(employee, hour)) return false;
    final start = _startOf(date, hour);
    final end = start.add(item.duration);
    // no booking bef
    if (start.isBefore(DateTime.now())) return false;
    // must finish bef closse
    if (!_endsBy(end, shop.closeHour, date)) return false;
    if (!_endsBy(end, employee.workEndHour, date)) return false;
    if (hasConflict(employeeId: employee.id, start: start, end: end)) {
      return false;
    }
    return true;
  }
  // check overlap
  bool hasConflict({
    required String employeeId,
    required DateTime start,
    required DateTime end,
  }) {
    for (final b in bookings) {
      if (b.employeeId != employeeId) continue;
      if (b.status == BookingStatus.cancelled) continue;
      if (start.isBefore(b.endDate) && end.isAfter(b.startDate)) {
        return true;
      }
    }
    return false;
  }
  // bool= true iif {end !after close}
  bool _endsBy(DateTime end, int closeHour, DateTime date) {
    final closing = DateTime(date.year, date.month, date.day, closeHour);
    return !end.isAfter(closing);
  }
  // Date + hour = a DateTime
  DateTime _startOf(DateTime date, int hour) {
    return DateTime(date.year, date.month, date.day, hour);
  }
  String _newId() => 'b${bookings.length + 1}';
  // booking new sta
  Booking _withStatus(Booking old, BookingStatus status) {
    return Booking(
      id: old.id,
      customerId: old.customerId,
      shopId: old.shopId,
      employeeId: old.employeeId,
      menuItemId: old.menuItemId,
      totalFee: old.totalFee,
      status: status,
      bookingDate: old.bookingDate,
      timeSlot: old.timeSlot,
      endDate: old.endDate,
    );
  }
}