import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:np2026fe/models/ingredients/Ingredient.dart';
import 'package:np2026fe/repositories/ingredients_repository/IngredientRepository.dart';
import 'package:np2026fe/services/CrudService.dart';

class IngredientService extends CrudService<Ingredient> {
  final String path = 'http://127.0.0.1:8080/data';
  final Dio dio;

  IngredientService({required this.dio});

  @override
  Future<List<Ingredient>> findAll() async {
    var response = await dio.get('$path/getAllIngredient');
    List<Ingredient> lst = [];
    (response.data as List<dynamic>).forEach((element) {
      lst.add(Ingredient.fromJson(element));
    });
    (response.data as List<dynamic>).map(
      (e) => lst.add(Ingredient.fromJson(e)),
    );
    return lst;
  }

  @override
  Future<int> removeById(int id) async{
    var response = await dio.delete('$path/removeIngredientById/$id');
    return response.data;
  }

  @override
  Future<int> removeEntity(E) {
    // TODO: implement removeEntity
    throw UnimplementedError();
  }

  @override
  Future<Ingredient> save(e) async {  
    var response = await dio.post(
      '$path/addNewIngredient',
      data: jsonEncode(e),
    );
    return Ingredient.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<int> updateEntity(E) {
    // TODO: implement updateEntity
    throw UnimplementedError();
  }
}
