import 'package:clean_arch_test/features/home/data/models/products/product.dart';

class ProductEntity {
  final int id;
  final double price, rating;
  final String title, description;
  final bool isDeleted;

  ProductEntity({
    required this.id,
    required this.price,
    required this.rating,
    required this.title,
    required this.description,
    this.isDeleted = false,
  });

  Product toModel() => Product(
    id: id,
    price: price,
    rating: rating,
    title: title,
    description: description,
    isDeleted: isDeleted,
  );
}
