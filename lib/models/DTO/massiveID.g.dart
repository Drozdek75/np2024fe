// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'massiveID.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

massiveID _$massiveIDFromJson(Map<String, dynamic> json) => massiveID(
  ids: (json['ids'] as List<dynamic>).map((e) => (e as num).toInt()).toList(),
);

Map<String, dynamic> _$massiveIDToJson(massiveID instance) => <String, dynamic>{
  'ids': instance.ids,
};
