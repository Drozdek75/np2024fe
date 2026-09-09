part of 'ingredient_type_bloc.dart';

@immutable
sealed class IngredientTypeState  extends Equatable{}

final class IngredientTypeInitial extends IngredientTypeState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class IngredientTypeAddNewState extends IngredientTypeState {

   int key;
   List<IngredientType> ingredients;

   IngredientTypeAddNewState({required this.key, required this.ingredients});

  @override
  // TODO: implement props
  List<Object?> get props => [key, ingredients];

}


class IngredientTypeLoadState extends IngredientTypeState {

 int key;
 List<IngredientType> data;

 IngredientTypeLoadState({required this.key, required this.data});

  @override
  // TODO: implement props
  List<Object?> get props => [key];
  
}

class IngredientTypeRemoveState extends IngredientTypeState {

  int id;
  IngredientTypeRemoveState({required this.id});


  @override
  // TODO: implement props
  List<Object?> get props => [id];
  
}
