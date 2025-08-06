import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_application_1/screens/homescreen.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        padding: EdgeInsets.only(top: 100, bottom: 40),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/welcome4.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "MoMo Mia",
              style: GoogleFonts.pacifico(fontSize: 50, color: Color.fromARGB(255, 238, 5, 44)),
            ),
            Column(
              children: [
                Text(
                  "Welcome to MoMo Mia",
                  style: TextStyle(
                    fontSize: 25,
                    color: const Color.fromARGB(255, 238, 5, 44),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 30),
                InkWell(
                  splashColor: Colors.orange,
                  onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Homescreen()));
                },
                child:Ink(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15,horizontal: 30),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 5, 172, 255),
                      borderRadius: BorderRadius.circular(20), 
                    ),
                    child: Text("Visit",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                    ),
                  ),
                ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
