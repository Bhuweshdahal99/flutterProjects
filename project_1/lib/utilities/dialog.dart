import 'package:flutter/material.dart';
import 'package:project_1/utilities/button.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;
 DialogBox({ 
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
    
    });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor:  const Color.fromARGB(255, 255, 251, 251),
      content: SizedBox(
        height: 130,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            TextField(
              controller:controller ,
              decoration: InputDecoration(
                hintText: "your plan",
                border: OutlineInputBorder(),
              ),
            ),
            Row(
                mainAxisAlignment : MainAxisAlignment.end,
              children: [
                myButton(
                  text: "Save",
                 onPressed: onSave ),
                
                const SizedBox(width : 10),
                myButton(text: "Cancel", onPressed: onCancel ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
