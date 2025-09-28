import 'package:flutter/material.dart';
import 'package:online_shopping/models/Product.dart';
import 'package:online_shopping/pages/details/details_screen.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:provider/provider.dart';

import '../../../constants.dart';
import '../../../providers/user_provider.dart';
import '../../../providers/product_provider.dart';

class ItemCard extends StatelessWidget {
  final Product product;
  final Function? press;
  const ItemCard({
    Key? key,
    required this.product,
    this.press,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var paletteGenerator;
    var itemBackgroundColor = Color(0xFF23FF23);

    Future<PaletteGenerator> _updatePaletteGenerator() async {
      ImageProvider imageProvider;
      if (product.image.startsWith('http')) {
        imageProvider = NetworkImage(product.image);
      } else {
        imageProvider = AssetImage(product.image);
      }

      try {
        paletteGenerator =
            await PaletteGenerator.fromImageProvider(imageProvider);
        return paletteGenerator;
      } catch (e) {
        // Return a default palette if image loading fails
        return PaletteGenerator.fromColors([
          PaletteColor(Colors.pink.shade100, 1),
        ]);
      }
    }

    return FutureBuilder<PaletteGenerator>(
      future: _updatePaletteGenerator(),
      builder:
          (BuildContext context, AsyncSnapshot<PaletteGenerator> snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.waiting:
            return Center(child: CircularProgressIndicator());
          default:
            itemBackgroundColor =
                snapshot.data?.dominantColor?.color ?? Colors.pink.shade100;
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(
                    product: product,
                    itemBackgroundColor: itemBackgroundColor,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(kDefaultPaddin),
                        decoration: BoxDecoration(
                          color: itemBackgroundColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.grey,
                          ),
                        ),
                        child: Hero(
                          tag: "${product.id}",
                          child: product.image.startsWith('http')
                              ? Image.network(
                                  product.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.error_outline, size: 50);
                                  },
                                )
                              : Image.asset(
                                  product.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(Icons.error_outline, size: 50);
                                  },
                                ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: kDefaultPaddin / 4),
                    child: Text(
                      product.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$${product.price}",
                      ),
                      Row(
                        children: [
                          Icon(Icons.star, size: 20, color: Color.fromARGB(255, 188, 46, 124)),
                          Icon(Icons.star, size: 20, color: Color.fromARGB(255, 188, 46, 124)),
                          Icon(Icons.star, size: 20, color: Color.fromARGB(255, 188, 46, 124)),
                          Icon(Icons.star_outline, size: 20, color: Color.fromARGB(255, 188, 46, 124)),
                          Icon(Icons.star_outline, size: 20, color: Color.fromARGB(255, 188, 46, 124)),
                          Builder(
                            builder: (context) {
                              final userProvider = Provider.of<UserProvider>(context, listen: false);
                              if (userProvider.currentUser?.role == 'admin') {
                                return IconButton(
                                  icon: Icon(Icons.delete, color: Color.fromARGB(255, 244, 54, 190), size: 22),
                                  onPressed: () async {
                                    await Provider.of<ProductProvider>(context, listen: false).deleteProduct(product.id!);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Produit supprimé')),
                                    );
                                  },
                                );
                              } else {
                                return SizedBox.shrink();
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            );
        }
      },
    );
  }
}
