import 'package:flutter/material.dart';

class Mydistricts extends StatefulWidget {
  const Mydistricts({super.key});

  @override
  State<Mydistricts> createState() => _MydistrictsState();
}

class _MydistrictsState extends State<Mydistricts> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar:
      AppBar(title: const Text("My Districts"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24
        ),
      ),



    );
  }
}
