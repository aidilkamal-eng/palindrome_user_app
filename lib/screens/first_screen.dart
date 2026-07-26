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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background.png"),
            fit: BoxFit.cover,
          )
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/ic_photo.png", width: 116, height: 116,),

              SizedBox(height: 51,),

              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: "Name",
                  floatingLabelBehavior: FloatingLabelBehavior.never,
                ),
              ),

              SizedBox(height: 15,),

              TextField(
                controller: _sentenceController,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    labelText: "Palindrome",
                    floatingLabelBehavior: FloatingLabelBehavior.never,
                ),
              ),

              SizedBox(height: 45,),

              ElevatedButton(
                child: Text('CHECK', style: TextStyle(color: Colors.white),),
                onPressed: _onCheckedPressed,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 41),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Color.fromRGBO(43, 99, 123, 1),
                ),
              ),

              SizedBox(height: 15,),

              ElevatedButton(
                child: Text('NEXT', style: TextStyle(color: Colors.white),),
                onPressed: _onNextPressed,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 41),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: Color.fromRGBO(43, 99, 123, 1),
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
}
