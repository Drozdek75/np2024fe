part of 'ingredient_type_bloc.dart';

@immutable
sealed class IngredientTypeEvent {}

class IngredientTypeAddNew extends IngredientTypeEvent {
  IngredientType ing;

  IngredientTypeAddNew({required this.ing});
}

class IngredientTypeLoad extends IngredientTypeEvent {}

class IngredientTypeSetNome extends IngredientTypeEvent {
  String nome;

  IngredientTypeSetNome({required this.nome});
}

class IngredientTypeSetNote extends IngredientTypeEvent {
  String note;

  IngredientTypeSetNote({required this.note});

}

class IngredientTypeDelete extends IngredientTypeEvent {
  List<int> id;

  IngredientTypeDelete({required this.id});
}
