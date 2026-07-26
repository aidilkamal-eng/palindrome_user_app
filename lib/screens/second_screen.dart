import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:palindrome_user_app/providers/app_state_provider.dart';
import 'third_screen.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Second Screen')),
      body: Consumer<AppStateProvider>(
        builder: (context, appState, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Welcome'),

                Text(appState.userName),

                Text(appState.selectedUser != null ? '${appState.selectedUser!.firstName} ${appState.selectedUser!.lastName}' : 'No user selected yet'),

                ElevatedButton(
                  child: Text('Choose a User'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ThirdScreen()),
                    );
                  }
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

