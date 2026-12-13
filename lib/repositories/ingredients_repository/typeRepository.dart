import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:np2026fe/models/DTO/massiveID.dart';
import 'package:np2026fe/models/ingredients/IngredientType.dart';

class TypeRepository {
  final String path = 'http://localhost:8087/data';

  final dio = Dio();

  Future<bool> addNewType(IngredientType type) async {
    final response = await dio.post("$path/addType", data: jsonEncode(type));
    return true;
  }

  Future<List<IngredientType>> getAllIngredientType() async {
    final response = await dio.get("$path/allType");
    List<IngredientType> lstRet = [];
    response.data.forEach((element) {
      lstRet.add(
        IngredientType(
          id: element['id'],
          name: element['name'],
          note: element['note'],
        ),
      );
    });
    return lstRet;
  }

  Future<void> removeIngredientType(List<int> id) async {
    massiveID massive = massiveID(ids: id);

    final response = await dio.delete(
      "$path/removeType",
      data: massive.toJson(),
    );
    print(response);
  }
}
