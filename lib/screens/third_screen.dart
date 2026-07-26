import 'package:flutter/material.dart';
import 'package:palindrome_user_app/providers/app_state_provider.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:palindrome_user_app/providers/user_list_provider.dart';
import '../models/user_model.dart';

class ThirdScreen extends StatefulWidget {
  const ThirdScreen({super.key});

  @override
  State<ThirdScreen> createState() => _ThirdScreenState();
}

class _ThirdScreenState extends State<ThirdScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserListProvider>().fetchInitialUsers();
    });

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<UserListProvider>().fetchNextPage();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onUserTapped(User user) {
    context.read<AppStateProvider>().setSelectedUser(user);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Choose a User', style: TextStyle(fontWeight: FontWeight.bold),), backgroundColor: Colors.white, centerTitle: true,),
      body: Consumer<UserListProvider>(
        builder: (context, userListProvider, child) {
          if (userListProvider.isLoading && userListProvider.users.isEmpty) {
            return Center(child: CircularProgressIndicator());
          } else if (userListProvider.errorMessage != null && userListProvider.users.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48,),
                  Text(userListProvider.errorMessage!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => context.read<UserListProvider>().fetchInitialUsers(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (userListProvider.users.isEmpty && !userListProvider.isLoading && userListProvider.errorMessage == null) {
            return Column(
              children: [
                Icon(Icons.switch_account_outlined),

                Text('No users found'),
              ],
            );
          } else {
            return RefreshIndicator(
              onRefresh: () => userListProvider.refresh(),
              child: ListView.builder(
                controller: _scrollController,
                itemCount: userListProvider.users.length + (userListProvider.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == userListProvider.users.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final user = userListProvider.users[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        ListTile(
                          leading: CircleAvatar(
                            backgroundImage: CachedNetworkImageProvider(user.avatar),
                          ),
                          title: Text('${user.firstName} ${user.lastName}', style: TextStyle(fontWeight: FontWeight.bold),),
                          subtitle: Text(user.email),
                          onTap: () => _onUserTapped(user),
                        ),

                        Divider(
                          thickness: 0.3,
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
