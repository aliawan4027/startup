/// User model for the application
/// Represents a registered user in the system
class User {
  final String email;
  final String password;
  final String name;
  final DateTime createdAt;

  User({
    required this.email,
    required this.password,
    required this.name,
    required this.createdAt,
  });

  /// Convert User to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'],
      password: json['password'],
      name: json['name'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  /// Create a copy of User with updated fields
  User copyWith({
    String? email,
    String? password,
    String? name,
    DateTime? createdAt,
  }) {
    return User(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'User(email: $email, name: $name, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.email == email &&
        other.name == name &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return email.hashCode ^ name.hashCode ^ createdAt.hashCode;
  }
}
