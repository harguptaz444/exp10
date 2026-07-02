import 'package:flutter/material.dart';

void main() => runApp(CounterApp());

class CounterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CounterScreen(),
    ); // MaterialApp
  }
}

class CounterScreen extends StatefulWidget {
  @override
  _CounterScreenState createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
  List<String> _history = [];

  void _increment() {
    setState(() {
      int previous = _counter;
      _counter++;
      _history.add('$previous, Increment, $_counter');
    });
  }

  void _decrement() {
    setState(() {
      int previous = _counter;
      _counter--;
      _history.add('$previous, Decrement, $_counter');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Simple Counter')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter Value:', style: TextStyle(fontSize: 22)),
            Text('$_counter', style: TextStyle(fontSize: 40)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _decrement,
                  child: Text('-'),
                ), // ElevatedButton
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _increment,
                  child: Text('+'),
                ), // ElevatedButton
              ],
            ), // Row
            SizedBox(height: 30),
            Text('Value History:'),
            Expanded(
              child: ListView.builder(
                itemCount: _history.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text('#${index + 1}'),
                    title: Text(_history[index]),
                  );
                }, // itemBuilder
              ), // ListView.builder
            ), // Expanded
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}