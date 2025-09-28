import 'package:flutter/material.dart';
import 'package:online_shopping/constants.dart';
import 'package:online_shopping/pages/cart/cart.dart';
import 'package:online_shopping/pages/home/components/body.dart';
import 'package:online_shopping/size_config.dart';
import 'package:online_shopping/widgets/custom_text_feld.dart' as custom;
import 'package:online_shopping/pages/add_product.dart';
import 'package:provider/provider.dart';
import 'package:online_shopping/pages/alerts_page.dart';
import 'package:online_shopping/pages/history_page.dart';
import 'package:online_shopping/providers/user_provider.dart';
import 'package:online_shopping/pages/login.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    final userProvider = Provider.of<UserProvider>(context);
    final isAdmin = userProvider.currentUser?.role == 'admin';
    print('Rôle utilisateur courant : 2${userProvider.currentUser?.role}');
    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: buildAppBar(context, isAdmin),
      body: Column(
        children: [
          Expanded(child: Body()),
        ],
      ),
      floatingActionButton: isAdmin
        ? FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddProductPage()),
          );
        },
        backgroundColor: const Color.fromARGB(255, 244, 54, 190),
            child: Icon(Icons.add, color: Colors.black),
          )
        : null,
    );
  }

  AppBar buildAppBar(BuildContext context, bool isAdmin) {
    return AppBar(
      backgroundColor: const Color.fromARGB(255, 244, 54, 190),
      automaticallyImplyLeading: false,
      elevation: 0,
      title: custom.SearchBar(
        icon: Icon(
          Icons.search,
          color: Colors.black,
        ),
        hintText: 'Search on MimaBeauty',
      ),
      actions: <Widget>[
        if (isAdmin) ...[
          IconButton(
            icon: Icon(
              Icons.history,
              color: Colors.black,
              size: 32,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HistoryPage(),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(
              Icons.warning,
              color: Colors.orange,
              size: 32,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AlertsPage(),
                ),
              );
            },
          ),
        ],
        if (!isAdmin)
        IconButton(
          icon: Icon(
            Icons.shopping_cart_outlined,
            size: 35,
              color: Colors.black,
          ),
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
        IconButton(
          icon: Icon(
            Icons.logout,
            color: Colors.black,
          ),
          onPressed: () async {
            await Provider.of<UserProvider>(context, listen: false).logout();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            );
          },
        ),
        SizedBox(width: kDefaultPaddin / 2)
      ],
    );
  }
}
