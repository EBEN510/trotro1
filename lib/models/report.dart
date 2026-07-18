class Report {

  final int? id;

  final int? bookingId;

  final String category;

  final String description;

  final int rating;

  final String reportDate;

  Report({

    this.id,

    this.bookingId,

    required this.category,

    required this.description,

    required this.rating,

    required this.reportDate,

  });

  // Convert Report object to Map (for SQLite)
  Map<String, dynamic> toMap() {

    return {

      'id': id,

      'bookingId': bookingId,

      'category': category,

      'description': description,

      'rating': rating,

      'reportDate': reportDate,

    };

  }

  // Convert Map from SQLite to Report object
  factory Report.fromMap(Map<String, dynamic> map) {

    return Report(

      id: map['id'],

      bookingId: map['bookingId'],

      category: map['category'],

      description: map['description'],

      rating: map['rating'],

      reportDate: map['reportDate'],

    );

  }

}