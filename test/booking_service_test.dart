// import 'package:barber_app/models/Employee.dart';
// import 'package:barber_app/models/booking.dart';
// import 'package:barber_app/models/shop.dart';
// import 'package:barber_app/services/booking_service.dart';
// import 'package:barber_app/services/customer_service.dart';
// import 'package:barber_app/services/shop_service.dart';

// import 'package:flutter_test/flutter_test.dart';

// void main() {
//   late CustomerService customerService;
//   late ShopService shopService;
//   late BookingService bookingService;
//   late Shop shop;
//   late Employee barber1;
//   late Employee barber2;

//   final startTime = DateTime(2026, 12, 10, 10, 0);

//   setUp(() {
//     customerService = CustomerService(customers: []);
//     shopService = ShopService(shops: []);

//     // Replace constructors below with your actual model constructors
//     customerService.customers.addAll([
//       dynamicCustomer(id: 'C1', name: 'Sokha'),
//       dynamicCustomer(id: 'C2', name: 'Dara'),
//     ]);

//     barber1 = Employee(
//       id: 'E1',
//       name: 'Alex',
//       isAvailable: true,
//       workStartHour: 9,
//       workEndHour: 17, shopId: '', specialization: '',
//     );

//     barber2 = Employee(
//       id: 'E2',
//       name: 'Sam',
//       isAvailable: true,
//       workStartHour: 10,
//       workEndHour: 18, shopId: '', specialization: '',
//     );

//     shop = Shop(
//       id: 'S1',
//       name: 'Classic Cuts',
//       openHour: 9,
//       closeHour: 18,
//       employees: [barber1, barber2],
//       services: [
//         dynamicService(
//           id: 'SRV1',
//           price: 20.0,
//           duration: const Duration(minutes: 30),
//         ),
//       ], shopId: '', address: '',
//     );

//     shopService.shops.add(shop);

//     bookingService = BookingService(
//       customerService: customerService,
//       shopService: shopService,
//     );
//   });

//   test('createBooking succeeds for valid customer, shop, service, and employee', () {
//     final booking = bookingService.createBooking(
//       customerId: 'C1',
//       shopId: 'S1',
//       employeeServiceId: 'SRV1',
//       startDate: startTime,
//       employeeId: 'E1',
//     );

//     expect(booking, isNotNull);
//     expect(booking!.customerId, 'C1');
//     expect(booking.employeeId, 'E1');
//     expect(booking.endDate, DateTime(2026, 12, 10, 10, 30));
//     expect(booking.status, BookingStatus.confirmed);
//   });

//   test('createBooking fails when employee has overlapping booking', () {
//     bookingService.createBooking(
//       customerId: 'C1',
//       shopId: 'S1',
//       employeeServiceId: 'SRV1',
//       startDate: DateTime(2026, 12, 10, 10, 0),
//       employeeId: 'E1',
//     );

//     final secondBooking = bookingService.createBooking(
//       customerId: 'C2',
//       shopId: 'S1',
//       employeeServiceId: 'SRV1',
//       startDate: DateTime(2026, 12, 10, 10, 15),
//       employeeId: 'E1',
//     );

//     expect(secondBooking, isNull);
//   });

//   test('createBooking allows same time slot for a different employee', () {
//     bookingService.createBooking(
//       customerId: 'C1',
//       shopId: 'S1',
//       employeeServiceId: 'SRV1',
//       startDate: DateTime(2026, 12, 10, 10, 0),
//       employeeId: 'E1',
//     );

//     final otherBarberBooking = bookingService.createBooking(
//       customerId: 'C2',
//       shopId: 'S1',
//       employeeServiceId: 'SRV1',
//       startDate: DateTime(2026, 12, 10, 10, 0),
//       employeeId: 'E2',
//     );

//     expect(otherBarberBooking, isNotNull);
//     expect(otherBarberBooking!.employeeId, 'E2');
//   });

//   test('cancelBooking returns false for wrong customer', () {
//     bookingService.createBooking(
//       customerId: 'C1',
//       shopId: 'S1',
//       employeeServiceId: 'SRV1',
//       startDate: startTime,
//       employeeId: 'E1',
//     );

//     final cancelled = bookingService.cancelBooking(
//       customerId: 'C2',
//       bookingId: 'B1',
//     );

//     expect(cancelled, isFalse);
//   });

//   test('updateBooking updates employee and time', () {
//     final existing = Booking(
//       id: 'B1',
//       customerId: 'C1',
//       shopId: 'S1',
//       employeeId: 'E1',
//       employeeServiceId: 'SRV1',
//       totalFee: 20.0,
//       bookingFee: 2.0,
//       status: BookingStatus.completed,
//       startDate: startTime,
//       endDate: startTime.add(const Duration(minutes: 30)),
//     );
//     bookingService.bookings.add(existing);

//     final newStart = DateTime(2026, 12, 10, 14, 0);
//     final updated = bookingService.updateBooking(
//       bookingId: 'B1',
//       customerId: 'C1',
//       employeeServiceId: 'SRV1',
//       employeeId: 'E2',
//       startDate: newStart,
//     );

//     expect(updated, isNotNull);
//     expect(updated!.employeeId, 'E2');
//     expect(updated.startDate, newStart);
//     expect(updated.endDate, DateTime(2026, 12, 10, 14, 30));
//   });
// }

// dynamic dynamicCustomer({required String id, required String name}) {
//   return _TestCustomer(id: id, name: name);
// }

// dynamic dynamicService({
//   required String id,
//   required double price,
//   required Duration duration,
// }) {
//   return _TestService(id: id, price: price, duration: duration);
// }

// class _TestCustomer {
//   final String id;
//   final String name;
//   _TestCustomer({required this.id, required this.name});
// }

// class _TestService {
//   final String id;
//   final double price;
//   final Duration duration;
//   _TestService({
//     required this.id,
//     required this.price,
//     required this.duration,
//   });
// }