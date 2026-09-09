import 'package:json_annotation/json_annotation.dart';

part 'ProductType.g.dart';

@JsonSerializable(explicitToJson: true)
class ProductType {

   int id;
   String name;

   ProductType({required this.id, required this.name});

   factory ProductType.fromJson(Map<String, dynamic> json) =>
      _$ProductTypeFromJson(json);

  Map<String, dynamic> toJson() => _$ProductTypeToJson(this);



}