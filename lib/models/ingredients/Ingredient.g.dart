// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Ingredient.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Ingredient _$IngredientFromJson(Map<String, dynamic> json) => Ingredient(
  name: json['name'] as String,
  ingredientType: IngredientType.fromJson(
    json['ingredientType'] as Map<String, dynamic>,
  ),
  price: (json['price'] as num).toDouble(),
  id: (json['id'] as num?)?.toInt(),
  description: json['description'] as String?,
  cost: (json['cost'] as num?)?.toDouble(),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$IngredientToJson(Ingredient instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'cost': instance.cost,
      'price': instance.price,
      'notes': instance.notes,
      'ingredientType': instance.ingredientType.toJson(),
    };
