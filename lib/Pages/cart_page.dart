import 'package:beauty_app/Components/cart_item.dart';
import 'package:beauty_app/models/cart.dart';
import 'package:beauty_app/models/skin_care.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, value, child) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //heading
            const Text(
              'My Cart',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: value.userCart.length,
                itemBuilder: (context, index) {
                  //get individual product
                  SkinCare individualSkincare = value.userCart[index];
                  //return the cart item
                  return CartItem(skinCare: individualSkincare);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
