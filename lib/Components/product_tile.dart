import 'package:beauty_app/models/skin_care.dart';
import 'package:flutter/material.dart';

class ProductTile extends StatelessWidget {
  final SkinCare skinCare;
  final void Function()? onTap;
  ProductTile({super.key, required this.skinCare, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 25),
      width: 200,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //broduct pic
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(skinCare.imagePath),
          ),
          // decription
          Text(skinCare.decription, style: TextStyle(color: Colors.grey[600])),
          //price + details
          Padding(
            padding: const EdgeInsets.only(left: 25.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //product name
                    Text(
                      skinCare.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    //price
                    Text(
                      skinCare.price,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                //plus button
                GestureDetector(
                  onTap: onTap,
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.pink[100],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ),
          //button to add in cart
        ],
      ),
    );
  }
}
