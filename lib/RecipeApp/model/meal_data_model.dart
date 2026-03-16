import 'package:flutter/material.dart';

enum Complexity { simple, challenging, hard }

enum Affordability { affordable, pricey, luxuries }

class MealModel {
  final String id;
  final List<String> categories;
  final String title;
  final String imageURL;
  final List<String> ingredient;
  final List<String> steps;
  final int duration;
  final Complexity complexity;
  final Affordability affordability;
  final bool isGlutenFree;
  final bool isLactoseFree;
  final bool isVegan;
  final bool isVegiterian;

  MealModel({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageURL,
    required this.ingredient,
    required this.steps,
    required this.duration,
    required this.complexity,
    required this.affordability,
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVegan,
    required this.isVegiterian,
  });
}
