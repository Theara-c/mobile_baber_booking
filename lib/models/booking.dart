import 'package:barber_app/generateId.dart';

enum BookingStatus { cancelled, completed, confirmed }

class Booking {
  static double feeRate = 0.50;
  final String shopId;
  final String id;
  final String? employeeId;
  final String customerId;
  final String employeeServiceId;
  final double bookingFee;
  final double totalFee;
  final BookingStatus status;
  final DateTime startDate;
  final DateTime endDate;

  Booking({
    String? id,
    this.employeeId,
    required this.customerId,
    required this.shopId,
    required this.employeeServiceId,
    required this.bookingFee,
    required this.totalFee,
    required this.status,
    required this.startDate,
    required this.endDate,
  }) : id = id ?? getId();
}
