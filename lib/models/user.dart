class User {
  final int? id;
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String createdAt;
  final String role; // 'admin' ou 'user'

  User({
    this.id,
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.createdAt,
    required this.role,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'firstName': firstName,
      'lastName': lastName,
      'createdAt': createdAt,
      'role': role,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      email: map['email'],
      password: map['password'],
      firstName: map['firstName'],
      lastName: map['lastName'],
      createdAt: map['createdAt'],
      role: map['role'] ?? 'user',
    );
  }
} 