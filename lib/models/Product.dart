import 'package:flutter/material.dart';

class Product {
  final int? id;
  final String image;
  final String title;
  final String description;
  final int price;
  final int size;
  final Color color;
  final String createdAt;

  Product({
    this.id,
    required this.image,
    required this.title,
    required this.price,
    required this.description,
    required this.size,
    this.color = Colors.red,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': title,
      'description': description,
      'price': price,
      'quantity': size,
      'imageUrl': image,
      'createdAt': createdAt,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      title: map['name'],
      price: map['price'],
      description: map['description'],
      image: map['imageUrl'] ?? '',
      size: map['quantity'],
      createdAt: map['createdAt'],
    );
  }

  Product copyWith({
    int? id,
    String? image,
    String? title,
    String? description,
    int? price,
    int? size,
    Color? color,
    String? createdAt,
  }) {
    return Product(
      id: id ?? this.id,
      image: image ?? this.image,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      size: size ?? this.size,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

String dummyText =
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since. When an unknown printer took a galley.";
