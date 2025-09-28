import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:online_shopping/providers/product_provider.dart';
import 'package:online_shopping/models/Product.dart';
import 'package:online_shopping/widgets/custom_text_feld.dart';
import 'package:online_shopping/providers/user_provider.dart';

class AddProductPage extends StatefulWidget {
  @override
  _AddProductPageState createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _imageUrlController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        title: _titleController.text,
        description: _descriptionController.text,
        price: int.parse(_priceController.text),
        size: int.parse(_quantityController.text),
        image: _imageUrlController.text,
        createdAt: DateTime.now().toIso8601String(),
      );
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final userName = "${userProvider.currentUser?.firstName ?? ''} ${userProvider.currentUser?.lastName ?? ''}";
      Provider.of<ProductProvider>(context, listen: false).addProduct(product, userName: userName);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Product'),
        backgroundColor: const Color.fromARGB(255, 244, 54, 190),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                hintText: 'Product Title',
                icon: Icon(Icons.title,
                    color: const Color.fromARGB(255, 188, 46, 124)),
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              CustomTextField(
                hintText: 'Description',
                icon: Icon(Icons.description,
                    color: const Color.fromARGB(255, 188, 46, 124)),
                controller: _descriptionController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a description';
                  }
                  return null;
                },
              ),
              CustomTextField(
                hintText: 'Price',
                icon: Icon(Icons.attach_money,
                    color: const Color.fromARGB(255, 188, 46, 124)),
                controller: _priceController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a price';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              CustomTextField(
                hintText: 'Quantity',
                icon: Icon(Icons.inventory,
                    color: const Color.fromARGB(255, 188, 46, 124)),
                controller: _quantityController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a quantity';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              CustomTextField(
                hintText: 'Image URL',
                icon: Icon(Icons.image,
                    color: const Color.fromARGB(255, 188, 46, 124)),
                controller: _imageUrlController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an image URL';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 244, 54, 190),
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                child: Text(
                  'Add Product',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
