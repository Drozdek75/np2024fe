import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:np2026fe/models/ingredients/Ingredient.dart';
import 'package:np2026fe/repositories/CrudRepository.dart';
import 'package:np2026fe/services/IngredientService.dart';

class IngredientRepository extends CrudRepository<Ingredient>{

  final IngredientService ingredientService;

  IngredientRepository({required this.ingredientService});
  
  
  
  @override
  Future<Ingredient> addNewEntity(Ingredient e) async {
     return await ingredientService.save(e);
  }
  
  @override
  Future<List<Ingredient>> findAll() async{
   ingredientService.findAll().then((value) {     
   },);
   return await ingredientService.findAll();
  }
  
  @override
  Future<int> removeById(int id) async{
    return await ingredientService.removeById(id);
  }

   
     


        

    }

