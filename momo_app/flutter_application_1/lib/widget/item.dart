import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/singlepage.dart';

class ItemWidget extends StatelessWidget {
  List img = [
    'cabbageMomo',
    'chillifried',
    'fried_chicken',
    'fried_buff',
    'steam_chicken',
    'fried_veg',
    'sushiMomo',
    'fried_veg',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 2,
      childAspectRatio: 0.65,
      children: [
        for (int i = 0; i < img.length; i++)
          Container(
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SinglePageView(img[i])),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.all(8),
                    child: Image.asset(
                      "images/${img[i]}.jpg",
                      height: 120,
                      width: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          img[i],
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                        SizedBox(),
                        Text(
                          "Price:",
                          style: TextStyle(fontSize: 16, color: Colors.black12),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding:EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$10",
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                     Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.deepOrangeAccent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(CupertinoIcons.add,size: 20,),
                     )
                    ],
                  ),
                  
                   ),
              ],
            ),
          ),
      ],
    );
  }
}
