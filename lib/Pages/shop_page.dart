import 'package:beauty_app/models/cart.dart';
import 'package:beauty_app/models/skin_care.dart';
import 'package:flutter/material.dart';
import 'package:beauty_app/Components/product_tile.dart';
import 'package:provider/provider.dart';
//import 'package:beauty_app/models/skin_care.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  //add product to Cart
  void addProductToCart(SkinCare skincare) {
    Provider.of<Cart>(context, listen: false).addItemToCart(skincare);
    _showAddedDialog();
  }

  void _showAddedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Successfully added'),
        content: const Text('Check your cart'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Column(
        children: [
          //search bar
          Container(
            padding: const EdgeInsets.all(12.0),
            margin: const EdgeInsets.symmetric(horizontal: 25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Search', style: TextStyle(color: Colors.grey)),
                Icon(Icons.search, color: Colors.grey),
              ],
            ),
          ),
          // Messege
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              'Glow with confidence. Shine with elegance.',
              style: TextStyle(color: Colors.grey),
            ),
          ),

          // hot picks
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text(
                  'Hot Picks🔥',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                ),
                Text(
                  'See all',
                  style: TextStyle(fontSize: 12, color: Colors.blue),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          Expanded(
            child: ListView.builder(
              itemCount: 3,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                //get skincare from shop list
                SkinCare skinCare = value.getSkincareList()[index];
                //return the skincare
                return ProductTile(
                  skinCare: skinCare,
                  onTap: () => addProductToCart(skinCare),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 50.0, left: 25.0, right: 25.0),
            child: Divider(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
