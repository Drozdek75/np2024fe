part of 'ingredient_bloc.dart';

sealed class IngredientState extends Equatable {
  const IngredientState();
  
  @override
  List<Object> get props => [];
}

final class IngredientInitial extends IngredientState {}

final class IngredientSave extends IngredientState {}

final class IngredientLoad extends IngredientState {
  List<Ingredient> lst;
  int key;

  IngredientLoad({required this.lst, required this.key});

  @override
  List<Object> get props => [key];
}


final class IngredientResetFormState extends IngredientState {

  int key;

  IngredientResetFormState({required this.key});

@override
  List<Object> get props => [key];

}

