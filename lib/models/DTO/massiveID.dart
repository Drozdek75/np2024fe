import 'package:json_annotation/json_annotation.dart';

part 'massiveID.g.dart';

@JsonSerializable(explicitToJson: true)
class massiveID {

    List<int> ids;


    massiveID({required this.ids});
      

      factory massiveID.fromJson(Map<String, dynamic> json) =>
      _$massiveIDFromJson(json);

  Map<String, dynamic> toJson() => _$massiveIDToJson(this);
     

    



}