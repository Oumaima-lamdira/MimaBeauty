import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:online_shopping/providers/favorites_provider.dart';
import 'package:online_shopping/providers/user_provider.dart';
import 'package:online_shopping/models/Product.dart';

import 'cart_counter.dart';

class CounterWithFavBtn extends StatelessWidget {
  final Product? product;

  const CounterWithFavBtn({
    Key? key,
    this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).currentUser;
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = product != null && user != null ? 
        favoritesProvider.isFavorite(user.id, product!.id) : false;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        CartCounter(),
        GestureDetector(
          onTap: () {
            if (product != null) {
              favoritesProvider.toggleFavorite(user, product!);
            }
          },
          child: Container(
            padding: EdgeInsets.all(8),
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 244, 54, 190),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              "assets/icons/heart.svg",
              color: isFavorite ? Colors.white : Colors.white54,
            ),
          ),
        )
      ],
    );
  }
}
