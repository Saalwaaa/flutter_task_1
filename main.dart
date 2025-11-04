
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: FirstPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
  
    return const _FirstPageContent();
  }
}

class _FirstPageContent extends StatefulWidget {
  const _FirstPageContent();

  @override
  State<_FirstPageContent> createState() => _FirstPageContentState();
}

class _FirstPageContentState extends State<_FirstPageContent> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  void _onNextPressed() {
    String name = firstController.text.trim();
    String email = secondController.text.trim();

    if (name.isEmpty || email.isEmpty) {
   
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Oops! Please fill in your name and email first'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondPage(
          firstText: name,
          secondText: email,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Login",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true, 
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

           
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('task_1/assets/profile.jpg'), 
            ),

            const SizedBox(height: 20),

            
            TextField(
              controller: firstController,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

        
            TextField(
              controller: secondController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

           
            ElevatedButton(
              onPressed: _onNextPressed,
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget {
  final String firstText;
  final String secondText;

  const SecondPage({super.key, required this.firstText, required this.secondText});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "Welcome, $firstText!\n",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
