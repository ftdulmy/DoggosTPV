class UserCredentialsDto {
  final String username;
  final String password;

  UserCredentialsDto({required this.username, required this.password});

  Map<String, dynamic> toJson() => {'username': username, 'password': password};
}

class User {
  final num id;
  final String name;
  final String lastName;
  final String username;
  final String role;
  final bool isActive;

  User({
    required this.id,
    required this.name,
    required this.lastName,
    required this.username,
    required this.role,
    required this.isActive,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as num,
      name: json['name'] as String,
      lastName: json['last_name'] as String,
      username: json['username'] as String,
      role: json['role'] as String,
      isActive: json['is_active'] as bool,
    );
  }
}
