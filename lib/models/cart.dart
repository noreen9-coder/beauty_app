import 'package:beauty_app/models/skin_care.dart';
import 'package:flutter/material.dart';

class Cart extends ChangeNotifier {
  //list of skinecare for sale
  List<SkinCare> skincareShop = [
    SkinCare(
      name: 'Cream',
      price: '10\$',
      imagePath: 'lib/image/cream.png',
      decription: 'Moisturizing Cream',
    ),

    SkinCare(
      name: 'Perfume',
      price: '200\$',
      imagePath: 'lib/image/perfuem.png',
      decription: 'Elegant Bloom Perfume',
    ),

    SkinCare(
      name: 'Serum',
      price: '20\$',
      imagePath: 'lib/image/serum.png',
      decription: 'Vitamin C Serum',
    ),
  ];
  //list of item in user cart
  List<SkinCare> userCart = [];
  //get list of skin care for sale
  List<SkinCare> getSkincareList() {
    return skincareShop;
  }

  //get cart
  List<SkinCare> getSkincareCart() {
    return userCart;
  }

  //add item to cart
  void addItemToCart(SkinCare skincare) {
    userCart.add(skincare);
    notifyListeners();
  }

  //remove item from cart
  void removeItemFromCart(SkinCare skincare) {
    userCart.remove(skincare);
    notifyListeners();
  }
}
