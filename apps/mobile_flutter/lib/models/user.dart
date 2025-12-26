class User {
  final int userId;
  final String name;
  final String email;
  final String role;
  final String? imageUrl;

  const User({
    required this.userId,
    required this.name,
    required this.email,
    required this.role,
    this.imageUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['userId'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'role': role,
      if (imageUrl != null) 'imageUrl': imageUrl,
    };
  }
}

