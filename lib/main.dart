import 'package:flutter/material.dart';
import 'todo.dart';

void main() {
  runApp(const MyAPP());
}

class MyAPP extends StatefulWidget {
  const MyAPP({super.key});

  @override
  State<MyAPP> createState() => _MyAPPState();
}

class _MyAPPState extends State<MyAPP> {
  bool _isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Todo Application", style: TextStyle(fontSize: 25)),
          centerTitle: true,
          toolbarHeight: 75,
          actions: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Switch(
                   value: _isDarkMode,
                    onChanged: (bool value) {
                      setState(() {
                        _isDarkMode = value;
                      });
                    },
                  ),
                  _isDarkMode?Icon(Icons.dark_mode): Icon(Icons.light_mode),

                  
                ],
              ),
            ),
          ],
        ),
        body: Todo(),
      ),
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
    );
  }
}
