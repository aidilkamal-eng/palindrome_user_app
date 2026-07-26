import 'package:flutter/cupertino.dart';
import '../models/user_model.dart';

class UserListProvider extends ChangeNotifier {
  List<User> users = [];
  int currentPage = 1;
  int totalPages = 1;
  bool isLoading = false;
  bool isLoadingMore = false;
  String? errorMessage;

  Future<void> fetchInitialUsers() async { ... }
  Future<void> fetchNextPage() async { ... }
  Future<void> refresh() async { ... }
}