import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SinglePageView extends StatelessWidget {
  String img;
  SinglePageView(this.img);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 30, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 25),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back_ios_new, color: Colors.black),
                  ),
                ),
                SizedBox(height: 60),
                Center(
                  child: Image.asset(
                    "images/$img.jpg",
                    width: MediaQuery.of(context).size.width / 1.1,
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: EdgeInsets.only(left: 25, right: 40),
                  child: Column(
                    children: [
                      Text(
                        "MoMoMia",
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        img,
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.all(15),
                              width: 120,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black),
                                color: Colors.grey.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    CupertinoIcons.add,
                                    size: 18,
                                    color: Colors.black,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "0",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                    ),
                                  ),
                                   SizedBox(width: 10),
                                  Icon(
                                    CupertinoIcons.minus,
                                    size: 18,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              " Price: \$ 10",
                              style: TextStyle(fontSize: 18, color: Colors.black),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 30,),
                      Text(
                        "Dumplings warm and filled with cheer,Little bites that disappear!",
                        style: TextStyle(fontSize: 15, color: Colors.black),
                      ),
                      SizedBox(height: 30,),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                           Container(
                            padding: EdgeInsets.symmetric(vertical: 20,horizontal: 50),
                            decoration: BoxDecoration(
                              color:  Colors.deepOrange,
                              borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                "Add to Cart",
                                style: TextStyle(fontSize: 18, color: Colors.white,letterSpacing: 1),
                                ),
                           ),
                            Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 250, 16, 90),
                              borderRadius: BorderRadius.circular(10),
                              ),
                              child:Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                              )
                              ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
