class User {

  final int? id;

  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;

  User({

    this.id,

    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,

  });

  // Convert User object to Map (for SQLite)
  Map<String, dynamic> toMap() {

    return {

      'id': id,

      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'password': password,

    };

  }

  // Convert Map from SQLite to User object
  factory User.fromMap(Map<String, dynamic> map) {

    return User(

      id: map['id'],

      fullName: map['fullName'],
      email: map['email'],
      phoneNumber: map['phoneNumber'],
      password: map['password'],

    );

  }

}