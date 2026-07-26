import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:palindrome_user_app/providers/app_state_provider.dart';
import 'package:palindrome_user_app/utils/palindrome_checker.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _sentenceController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _sentenceController.dispose();
    super.dispose();
  }
  
  void _onCheckedPressed() {
    String input = _sentenceController.text;
    final bool result = isPalindrome(input);
    final String message = result ? 'Is palindrome' : 'Not palindrome';

    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Palindrome result'),
            content: Text(message),
            actions: <Widget>[
              TextButton(
                child: const Text('Ok'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              )
            ],
          );
        }
    );
  }

  void _onNextPressed() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill the name field!'),
        )
      );
    } else {
      context.read<AppStateProvider>().setUserName(_nameController.text);
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SecondScreen()),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Palindrome Check'),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: "Name"),
            ),

            SizedBox(height: 10,),

            TextField(
              controller: _sentenceController,
              decoration: InputDecoration(labelText: "Palindrome"),
            ),

            SizedBox(height: 10,),

            ElevatedButton(
              child: Text('Check'),
              onPressed: _onCheckedPressed,
            ),

            SizedBox(height: 10,),

            ElevatedButton(
              child: Text('Next'),
              onPressed: _onNextPressed,
            ),
          ],
        ),
      ),
    );
  }
}
