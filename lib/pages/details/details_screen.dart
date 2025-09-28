import 'package:flutter/material.dart';
import 'package:online_shopping/constants.dart';
import 'package:online_shopping/models/Product.dart';
import 'package:online_shopping/pages/cart/cart.dart';
import 'package:online_shopping/pages/details/components/body.dart';
import 'package:provider/provider.dart';
import 'package:online_shopping/providers/user_provider.dart';
import 'package:online_shopping/providers/product_provider.dart';

class DetailsScreen extends StatelessWidget {
  final Product product;
  final Color itemBackgroundColor;

  const DetailsScreen({
    Key? key,
    required this.product,
    required this.itemBackgroundColor,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // each product have a color
      backgroundColor: itemBackgroundColor,
      appBar: buildAppBar(context),
      body: Body(product: product),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    final isAdmin = Provider.of<UserProvider>(context, listen: false).currentUser?.role == 'admin';
    return AppBar(
      backgroundColor: itemBackgroundColor,
      elevation: 0,
      title: Text('Details'),
      actions: <Widget>[
        if (isAdmin)
          IconButton(
            icon: Icon(Icons.delete, color: Color.fromARGB(255, 244, 54, 190)),
            onPressed: () async {
              await Provider.of<ProductProvider>(context, listen: false).deleteProduct(product.id!);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Produit supprimé')),
              );
            },
          ),
        IconButton(
          icon: Icon(Icons.shopping_cart_outlined),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return CartScreen();
                },
              ),
            );
          },
        ),
        SizedBox(width: kDefaultPaddin / 2)
      ],
    );
  }
}
