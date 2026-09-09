import 'package:np2026fe/models/ingredients/IngredientType.dart';
import 'package:json_annotation/json_annotation.dart';


part 'Ingredient.g.dart';

@JsonSerializable(explicitToJson: true)
class Ingredient {

  int? id;
  String name;
  String? description;
  double? cost;
  double price;
  String? notes;
  IngredientType ingredientType;


  Ingredient({required this.name, required this.ingredientType, required this.price, this.id, this.description, this.cost, this.notes});

   factory Ingredient.fromJson(Map<String, dynamic> json) =>
      _$IngredientFromJson(json);

  Map<String, dynamic> toJson() => _$IngredientToJson(this);

}