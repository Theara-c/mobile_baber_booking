import 'package:barber_app/models/booking.dart';
import 'package:barber_app/models/customer.dart';
import 'package:barber_app/models/employee.dart';
import 'package:barber_app/models/menu_item.dart';
import 'package:barber_app/models/shop.dart';
import 'package:barber_app/services/booking_service.dart';
import 'package:barber_app/services/customer_service.dart';
import 'package:barber_app/services/shop_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const barber = Employee(
    id: 'E1',
    name: 'Dara',
    shopId: 'S1',
    specialization: 'Haircut',
    workStartHour: 9,
    workEndHour: 17,
  );
  const offBarber = Employee(
    id: 'E2',
    name: 'Rithy',
    shopId: 'S1',
    specialization: 'Haircut',
    workStartHour: 9,
    workEndHour: 17,
    isAvailable: false,
  );

  late Shop shop;
  late ShopService shopService;
  late BookingService service;

  // Always in the future, so the tests do not expire
  final now = DateTime.now();
  final date = DateTime(now.year, now.month, now.day + 7);

  setUp(() {
    shop = Shop(
      shopId: 'S1',
      name: 'Test Shop',
      openHour: 8,
      closeHour: 18,
      address: 'Phnom Penh',
      employees: [barber, offBarber],
      menuItems: [
        MenuItem(
          id: 'M1',
          name: 'Haircut',
          price: 10,
          duration: const Duration(hours: 1),
        ),
        MenuItem(
          id: 'M2',
          name: 'Hair colour',
          price: 25,
          duration: const Duration(hours: 2),
        ),
      ],
    );
    shopService = ShopService(shops: [shop]);
    service = BookingService(
      shopService: shopService,
      customerService: CustomerService(
        customers: [
          Customer(id: 'P1', name: 'Sok'),
          Customer(id: 'P2', name: 'Lina'),
        ],
      ),
    );
  });

  Booking? book({
    String customerId = 'P1',
    String employeeId = 'E1',
    String menuItemId = 'M1',
    TimeSlot time = TimeSlot.tenAM,
  }) {
    return service.createBooking(
      customerId: customerId,
      shopId: 'S1',
      employeeServiceId: menuItemId,
      employeeId: employeeId,
      bookingDate: date,
      timeSlot: time,
    );
  }

  Booking? confirm(Booking booking, {String customerId = 'P1'}) {
    return service.confirmPayment(
      customerId: customerId,
      bookingId: booking.id,
    );
  }

  bool cancel(Booking booking, {String customerId = 'P1'}) {
    return service.cancelBooking(
      customerId: customerId,
      bookingId: booking.id,
    );
  }

  Booking? update(Booking booking, TimeSlot time, {String menuItemId = 'M1'}) {
    return service.updateBooking(
      bookingId: booking.id,
      customerId: 'P1',
      employeeServiceId: menuItemId,
      employeeId: 'E1',
      bookingDate: date,
      timeSlot: time,
    );
  }

  List<TimeSlot> slots({String menuItemId = 'M1', String employeeId = 'E1'}) {
    return service.getAvailableTimeSlots(
      shopId: 'S1',
      employeeId: employeeId,
      employeeServiceId: menuItemId,
      bookingDate: date,
    );
  }

  group('createBooking', () {
    test('normal: creates a pending booking', () {
      final booking = book()!;

      expect(booking.status, BookingStatus.pending);
      expect(booking.totalFee, 10);
      expect(booking.endDate, DateTime(date.year, date.month, date.day, 11));
      expect(service.bookings, hasLength(1));
    });

    test('edge: back-to-back bookings are allowed', () {
      confirm(book()!);

      expect(book(customerId: 'P2', time: TimeSlot.elevenAM), isNotNull);
    });

    test('invalid: overlaps a confirmed booking', () {
      confirm(book()!);

      expect(book(customerId: 'P2'), isNull);
    });

    test('invalid: before the barber starts work', () {
      expect(book(time: TimeSlot.eightAM), isNull);
    });

    test('invalid: barber is not available', () {
      expect(book(employeeId: 'E2'), isNull);
    });
  });

  group('getAvailableTimeSlots', () {
    test('normal: 1 hour service fits from 9 AM to 4 PM', () {
      expect(slots(), hasLength(8));
      expect(slots().first, TimeSlot.nineAM);
      expect(slots().last, TimeSlot.fourPM);
    });

    test('normal: a confirmed booking removes its slot', () {
      confirm(book()!);

      expect(slots(), isNot(contains(TimeSlot.tenAM)));
    });

    test('edge: a 2 hour service cannot start at 4 PM', () {
      expect(slots(menuItemId: 'M2').last, TimeSlot.threePM);
    });
  });

  group('confirmPayment', () {
    test('normal: pending becomes confirmed', () {
      expect(confirm(book()!)!.status, BookingStatus.confirmed);
    });

    test('invalid: cannot confirm twice', () {
      final booking = book()!;
      confirm(booking);

      expect(confirm(booking), isNull);
    });
  });

  group('cancelBooking', () {
    test('normal: cancels a booking', () {
      expect(cancel(book()!), isTrue);
      expect(service.bookings.single.status, BookingStatus.cancelled);
    });

    test("invalid: cannot cancel another customer's booking", () {
      expect(cancel(book()!, customerId: 'P2'), isFalse);
    });
  });

  group('updateBooking', () {
    test('normal: moves a confirmed booking', () {
      final booking = confirm(book()!)!;

      expect(update(booking, TimeSlot.twoPM)!.timeSlot, TimeSlot.twoPM);
    });

    test('edge: does not clash with its own time', () {
      final booking = confirm(book()!)!;

      expect(update(booking, TimeSlot.tenAM), isNotNull);
    });

    test('invalid: pending booking cannot be updated', () {
      expect(update(book()!, TimeSlot.twoPM), isNull);
    });
  });
}