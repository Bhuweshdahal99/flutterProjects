import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final double price;
  final String title;
  final String image;

  const ProductCard({
    super.key,
    required this.price,
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(children: [
          Text(title,
          style: TextStyle(
            fontSize: 20,
            color: Colors.black54,
            
          ),
          ),
          const SizedBox(height: 5,),
          Text(' \$$price'),
          const SizedBox(height: 5,),
           Image.asset(image,height: 175,),
           
        ],
      ));
  }
}
