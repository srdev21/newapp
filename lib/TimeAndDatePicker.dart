import 'dart:math';

import 'package:flutter/material.dart';

 class TimeAndDatePicker extends StatefulWidget {

  @override
  State<TimeAndDatePicker> createState() => _TimeAndDatePickerState();
}

class _TimeAndDatePickerState extends State<TimeAndDatePicker> {
   String? time;

   String? date;

   pickedTime(context) async{
     final pickedTime= await showTimePicker(context: context,
         initialTime: TimeOfDay(hour: 6, minute: 30));
     time= '${pickedTime!.hour}h- ${pickedTime.minute}min';
     setState(() {

     });
     }

     pickedDate(context) async{
     final pickedDate= await showDatePicker(context: context,
         initialDate: DateTime(2000),
         firstDate: DateTime(1900),
         lastDate: DateTime(2200));
     date='${pickedDate!.day}/${pickedDate.month}/${pickedDate.year}';
     setState(() {

     });
     }

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(title: const Text("Time & Date Picker"),
       backgroundColor: Colors.blueAccent,
         titleTextStyle: TextStyle(
           color: Colors.white,
           fontWeight: FontWeight.bold,
           fontSize: 24
         ),
         ),
       body:  Center(

         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [
             Text('Picked time is: $time',
             style: TextStyle(
               fontWeight: FontWeight.bold,
               fontSize: 24,

             ),
             ),

            Text('Picked Date is: $date',
                       style: TextStyle(
                         fontWeight: FontWeight.bold,
                         fontSize: 24,

                       ),
                       ),

             ElevatedButton(onPressed: (){pickedTime(context);},
                 child: Text("Choose Time")),
ElevatedButton(onPressed: (){pickedDate(context);},
                 child: Text("Choose date")),

           ],
         ),
       ),
     );
   }
}
