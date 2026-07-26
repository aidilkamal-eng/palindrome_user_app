class User {
  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String avatar;

  User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      email: json['email'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      avatar: json['avatar'],
    );
  }
}

class UserListResponse {
  final List<User> users;
  final int page;
  final int totalPages;

  UserListResponse({required this.users, required this.page, required this.totalPages});

  factory UserListResponse.fromJson(Map<String, dynamic> json) {
    return UserListResponse(
        users: (json['data'] as List)
            .map((item) => User.fromJson(item as Map<String, dynamic>))
            .toList(),
        page: json['page'],
        totalPages: json['total_pages'],
    );
  }
}