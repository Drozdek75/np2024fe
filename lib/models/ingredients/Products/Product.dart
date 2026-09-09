import 'package:json_annotation/json_annotation.dart';
import 'package:np2026fe/models/ingredients/Products/ProductType.dart';

part 'Product.g.dart';

@JsonSerializable(explicitToJson: true)
class Product {
  int id;
  String name;
  String? description;
  ProductType type;
  int price;
  int? cost;
  String? notes;
  int vresion;

  Product(
    this.cost,
    this.description,
    this.notes, {
    required this.id,
    required this.name,
    required this.price,
    required this.type,
    required this.vresion,
  });

factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);

}
