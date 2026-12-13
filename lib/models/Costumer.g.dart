// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Costumer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Customer _$CustomerFromJson(Map<String, dynamic> json) => Customer(
  id: (json['id'] as num?)?.toInt(),
  firstName: json['firstName'] as String?,
  lastname: json['lastname'] as String?,
  shortName: json['shortName'] as String,
  address: json['address'] as String?,
  cf: json['cf'] as String?,
  piva: json['piva'] as String?,
  note: json['note'] as String?,
  dorbellName: json['dorbellName'] as String?,
  staircaseAndFloor: json['staircaseAndFloor'] as String?,
  logisticNote: json['logisticNote'] as String?,
  allerg: json['allerg'] as String?,
  internalNote: json['internalNote'] as String?,
);

Map<String, dynamic> _$CustomerToJson(Customer instance) => <String, dynamic>{
  'id': instance.id,
  'firstName': instance.firstName,
  'lastname': instance.lastname,
  'shortName': instance.shortName,
  'address': instance.address,
  'cf': instance.cf,
  'piva': instance.piva,
  'note': instance.note,
  'dorbellName': instance.dorbellName,
  'staircaseAndFloor': instance.staircaseAndFloor,
  'logisticNote': instance.logisticNote,
  'allerg': instance.allerg,
  'internalNote': instance.internalNote,
};
