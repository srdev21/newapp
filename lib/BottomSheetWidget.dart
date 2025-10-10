import 'package:flutter/material.dart';

class BottomSheetWidget extends StatefulWidget {
  const BottomSheetWidget({super.key});

  @override
  State<BottomSheetWidget> createState() => _BottomSheetWidgetState();
}

class _BottomSheetWidgetState extends State<BottomSheetWidget> {

  bottomSheet() {
    return showModalBottomSheet(
        isScrollControlled: true,
        // This is important for the shape to be visible
        backgroundColor: Colors.transparent, // Or your desired background color for the sheet itself
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            )
        ),
        context: context,
        builder: (_) {
          return Container(
            height: 400,
            // Instead of color directly, use decoration
            decoration: BoxDecoration(
              color: Colors.lightBlue, // Your desired content color
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            // Add your content here
            // child: Center(child: Text("Bottom Sheet Content")),
          );
        });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BottomSheet"),
        backgroundColor: Colors.blueAccent,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {

            bottomSheet();
          },

          child: Text(
            "BottomSheet",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),
        ),
      ),
    );

  }
}
