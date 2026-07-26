import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserListProvider extends ChangeNotifier {
  final UserApiService _apiService = UserApiService();

  List<User> users = [];
  int currentPage = 1;
  int totalPages = 1;
  bool isLoading = false;
  bool isLoadingMore = false;
  String? errorMessage;

  Future<void> fetchInitialUsers() async {
    isLoading = true;
    notifyListeners();

    try {
      errorMessage = null;
      final result = await _apiService.fetchUsers(page: 1);
      users = result.users;
      currentPage = result.page;
      totalPages = result.totalPages;
    }
    catch (e) {
      errorMessage = 'An unexpected error occurred: $e';
    }
    finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextPage() async {
    if (isLoadingMore == true || currentPage >= totalPages) {
      return;
    }

    isLoadingMore = true;
    notifyListeners();

    try {
      errorMessage = null;
      final result = await _apiService.fetchUsers(page: currentPage + 1);
      users.addAll(result.users);
      currentPage = result.page;
    }
    catch (e) {
      errorMessage = 'An unexpected error occurred: $e';
    }
    finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    currentPage = 1;

    await fetchInitialUsers();
  }
}