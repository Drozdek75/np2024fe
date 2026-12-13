import 'package:json_annotation/json_annotation.dart';

part 'Costumer.g.dart';

@JsonSerializable(explicitToJson: true)
class Customer {
  int? id;
  String? firstName;
  String? lastname;
  String shortName;
  String? address;
  String? cf;
  String? piva;
  String? note;
  String? dorbellName;
  String? staircaseAndFloor;
  String? logisticNote;
  String? allerg;
  String? internalNote;

  Customer({
    this.id,
    this.firstName,
    this.lastname,
    required this.shortName,
    this.address,
    this.cf,
    this.piva,
    this.note,
    this.dorbellName,
    this.staircaseAndFloor,
    this.logisticNote,
    this.allerg,
    this.internalNote,
  });

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerToJson(this);
}
