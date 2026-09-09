import 'package:json_annotation/json_annotation.dart';

part 'IngredientType.g.dart';

@JsonSerializable(explicitToJson: true)
class IngredientType {
  int? id;
  String name;
  String? note;
  int? hash=0;

  IngredientType({this.id, this.note, required this.name});

  factory IngredientType.fromJson(Map<String, dynamic> json) =>
      _$IngredientTypeFromJson(json);

  Map<String, dynamic> toJson() => _$IngredientTypeToJson(this);
}
