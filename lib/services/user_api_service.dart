import 'dart:convert';
import 'package:palindrome_user_app/models/user_model.dart';
import 'package:http/http.dart' as http;

class UserApiService {
  static const String _baseUrl = 'https://reqres.in/api/users';
  static const String _apiKey = 'free_user_3H0n7hpyTTz3wPwce0bNBdwjsNI';

  Future<UserListResponse> fetchUsers({required int page, int perPage = 10}) async {
    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'page': page.toString(),
      'per_page': perPage.toString(),
    });

    final response = await http.get(uri, headers: {'x-api-key': _apiKey});

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body);
      return UserListResponse.fromJson(jsonBody);
    } else {
      throw Exception('Failed to load users: ${response.statusCode}');
    }
  }
}