import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppBarPractice extends StatefulWidget {
  @override
  _AppBarPractice createState() => _AppBarPractice();
}

class _AppBarPractice extends State<AppBar> {
  void _incrementCounter() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100),

        child: AppBar(
          backgroundColor: Colors.blueAccent,
          elevation: 30,
          title: Center(child: Text("AppBar Practice")),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          leading: IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu, color: Colors.white, size: 32),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, color: Colors.white, size: 32),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text("FLutter Appbar "
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add, color: Colors.red),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
