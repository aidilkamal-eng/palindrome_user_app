import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:palindrome_user_app/providers/app_state_provider.dart';
import 'third_screen.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Second Screen', style: TextStyle(fontWeight: FontWeight.bold),), backgroundColor: Colors.white, centerTitle: true,),
      body: Consumer<AppStateProvider>(
        builder: (context, appState, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome', style: TextStyle(fontSize: 12),),

                    SizedBox(height: 2,),

                    Text(appState.userName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                  ],
                ),

                Center(child: Text(
                    appState.selectedUser != null
                        ? '${appState.selectedUser!.firstName} ${appState.selectedUser!.lastName}'
                        : 'No user selected yet',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  )
                ),

                ElevatedButton(
                    child: Text('Choose a User', style: TextStyle(color: Colors.white)),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ThirdScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 41),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      backgroundColor: Color.fromRGBO(43, 99, 123, 1),
                    ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

