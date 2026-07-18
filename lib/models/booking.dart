class Booking {

  final int? id;

  final String passengerName;
  final String origin;
  final String destination;

  final String fare;

  final String seatNumber;

  final String driverName;
  final String driverPhone;

  final String vehicleColor;
  final String plateNumber;

  final String paymentMethod;

  final String bookingDate;
  final String bookingTime;

  final String ticketNumber;

  Booking({

    this.id,

    required this.passengerName,
    required this.origin,
    required this.destination,

    required this.fare,

    required this.seatNumber,

    required this.driverName,
    required this.driverPhone,

    required this.vehicleColor,
    required this.plateNumber,

    required this.paymentMethod,

    required this.bookingDate,
    required this.bookingTime,

    required this.ticketNumber,

  });

  // Convert object to Map (for SQLite)
  Map<String, dynamic> toMap() {

    return {

      'id': id,

      'passengerName': passengerName,
      'origin': origin,
      'destination': destination,

      'fare': fare,

      'seatNumber': seatNumber,

      'driverName': driverName,
      'driverPhone': driverPhone,

      'vehicleColor': vehicleColor,
      'plateNumber': plateNumber,

      'paymentMethod': paymentMethod,

      'bookingDate': bookingDate,
      'bookingTime': bookingTime,

      'ticketNumber': ticketNumber,

    };

  }

  // Create object from SQLite Map
  factory Booking.fromMap(Map<String, dynamic> map) {

    return Booking(

      id: map['id'],

      passengerName: map['passengerName'],
      origin: map['origin'],
      destination: map['destination'],

      fare: map['fare'],

      seatNumber: map['seatNumber'],

      driverName: map['driverName'],
      driverPhone: map['driverPhone'],

      vehicleColor: map['vehicleColor'],
      plateNumber: map['plateNumber'],

      paymentMethod: map['paymentMethod'],

      bookingDate: map['bookingDate'],
      bookingTime: map['bookingTime'],

      ticketNumber: map['ticketNumber'],

    );

  }

}