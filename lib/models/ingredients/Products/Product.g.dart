// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
  (json['cost'] as num?)?.toInt(),
  json['description'] as String?,
  json['notes'] as String?,
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  price: (json['price'] as num).toInt(),
  type: ProductType.fromJson(json['type'] as Map<String, dynamic>),
  vresion: (json['vresion'] as num).toInt(),
);

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'type': instance.type.toJson(),
  'price': instance.price,
  'cost': instance.cost,
  'notes': instance.notes,
  'vresion': instance.vresion,
};
