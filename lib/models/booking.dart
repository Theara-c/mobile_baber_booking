import 'package:uuid/uuid.dart';

enum BookingStatus { pending, confirmed, cancelled }

enum TimeSlot {
  twelveAM(0),
  oneAM(1),
  twoAM(2),
  threeAM(3),
  fourAM(4),
  fiveAM(5),
  sixAM(6),
  sevenAM(7),
  eightAM(8),
  nineAM(9),
  tenAM(10),
  elevenAM(11),
  twelvePM(12),
  onePM(13),
  twoPM(14),
  threePM(15),
  fourPM(16),
  fivePM(17),
  sixPM(18),
  sevenPM(19),
  eightPM(20),
  ninePM(21),
  tenPM(22),
  elevenPM(23);

  final int hour;
  const TimeSlot(this.hour);
}

class Booking {
  static const double feeRate = 0.5;
  final String id;
  final String customerId;
  final String shopId;
  final String? employeeId;
  final String menuItemId;
  final double totalFee;
  final BookingStatus status;
  final DateTime bookingDate;
  final TimeSlot timeSlot;
  final DateTime endDate;
  Booking({
    String? id,
    required this.customerId,
    required this.shopId,
    this.employeeId,
    required this.menuItemId,
    required this.totalFee,
    required this.status,
    required this.bookingDate,
    required this.timeSlot,
    required this.endDate,
  }) : id = id ?? const Uuid().v4();
  double get bookingFee => totalFee * feeRate;
  double get remainingFee => totalFee - bookingFee;
  DateTime get startDate => DateTime(
    bookingDate.year,
    bookingDate.month,
    bookingDate.day,
    timeSlot.hour,
  );
  bool get isCompleted =>
      status == BookingStatus.confirmed && endDate.isBefore(DateTime.now());

  @override
  String toString() {
    return 'Booking(id: $id, customerId: $customerId, shopId: $shopId, '
        'employeeId: $employeeId, menuItemId: $menuItemId, totalFee: $totalFee, '
        'status: $status, bookingDate: $bookingDate, timeSlot: $timeSlot, '
        'endDate: $endDate)';
  }
}
