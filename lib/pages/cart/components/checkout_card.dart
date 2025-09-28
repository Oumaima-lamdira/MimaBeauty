import 'package:flutter/material.dart';
import 'package:online_shopping/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:online_shopping/providers/product_provider.dart';
import 'package:online_shopping/models/stock_movement.dart';
import 'package:online_shopping/providers/user_provider.dart';

class CheckoutCard extends StatelessWidget {
  const CheckoutCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            boxShadow: [
              BoxShadow(
                offset: Offset(0, -15),
                blurRadius: 20,
                color: Color(0xFFDADADA).withAlpha(15),
              )
            ],
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: "Total:\n",
                        children: [
                          TextSpan(
                            text: "\$${cart.totalAmount.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 190,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 244, 54, 190),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),
                        ),
                        onPressed: cart.itemCount == 0
                            ? null
                            : () async {
                                // Enregistrement des sorties de stock pour chaque produit acheté
                                final productProvider = Provider.of<ProductProvider>(context, listen: false);
                                final userProvider = Provider.of<UserProvider>(context, listen: false);
                                final userName = "${userProvider.currentUser?.firstName ?? ''} ${userProvider.currentUser?.lastName ?? ''}";
                                for (var cartItem in cart.items.values) {
                                  // Décrémente le stock
                                  final product = cartItem.product;
                                  final newQuantity = product.size - cartItem.quantity;
                                  await productProvider.updateProduct(
                                    product.copyWith(size: newQuantity),
                                  );
                                  // Ajoute un mouvement de sortie
                                  productProvider.addMovement(
                                    StockMovement(
                                      type: 'sortie',
                                      productName: product.title,
                                      description: 'Achat par utilisateur',
                                      date: DateTime.now(),
                                      userName: userName,
                                    ),
                                  );
                                }
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Processing Order...'),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                cart.clear();
                                Navigator.pop(context);
                              },
                        child: Text(
                          "Check Out",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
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
      },
    );
  }
}
