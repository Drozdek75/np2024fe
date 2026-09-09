// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'IngredientType.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IngredientType _$IngredientTypeFromJson(Map<String, dynamic> json) =>
    IngredientType(
      id: (json['id'] as num?)?.toInt(),
      note: json['note'] as String?,
      name: json['name'] as String,
    )..hash = (json['hash'] as num?)?.toInt();

Map<String, dynamic> _$IngredientTypeToJson(IngredientType instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'note': instance.note,
      'hash': instance.hash,
    };
