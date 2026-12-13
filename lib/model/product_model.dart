import 'package:finalproject/model/feature_model.dart';

class ProductModel {
  final String name;
  final double price;
  final double rating;
  final String category;
  final String image;
  final String description;
  final String supplier; // the company that made / supplies the product
  final List<FeatureModel> features;

  ProductModel({
    required this.name,
    required this.price,
    required this.rating,
    required this.category,
    required this.image,
    required this.description,
    required this.supplier,
    this.features = const [],
  });
}

