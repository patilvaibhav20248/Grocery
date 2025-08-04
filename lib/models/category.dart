import 'package:flutter/material.dart';

class Category {
  final String id;
  final String name;
  final IconData icon;
   // Add this line for the image URL

  Category({
    required this.id,
    required this.name,
    required this.icon,
     // Add this line to the constructor
  });
}