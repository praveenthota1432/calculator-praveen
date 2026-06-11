import 'package:flutter/material.dart';

class praveen_counter extends StatefulWidget {
  const praveen_counter({super.key});

  @override
  State<praveen_counter> createState() => _praveen_counterState();
}

class _praveen_counterState extends State<praveen_counter> {
  int num = 0;

  void increment() {
    setState(() {
      num++;
    });
  }

  void decrement() {
    setState(() {
      num--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter app")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: decrement,
              child: Container(
                height: 40,
                width: 40,
                color: Colors.amberAccent,
                child: Icon(Icons.remove),
              ),
            ),
            SizedBox(width: 50),
            Text(num.toString(), style: TextStyle(fontSize: 24)),
            SizedBox(width: 50),
            GestureDetector(
              onTap: increment,
              child: Container(
                height: 40,
                width: 40,
                color: Colors.amberAccent,
                child: Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}