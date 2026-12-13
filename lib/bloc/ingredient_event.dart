part of 'ingredient_bloc.dart';

sealed class IngredientEvent extends Equatable {
  const IngredientEvent();

  @override
  List<Object> get props => [];
}



class UpdateNameIngredientEvent extends IngredientEvent {
  String name;

  UpdateNameIngredientEvent({required this.name});
}

class UpdateDescriptionIngredientEvent extends IngredientEvent {
  String description;

  UpdateDescriptionIngredientEvent({required this.description});
}

class UpdateNoteIngredientEvent extends IngredientEvent {
  String notes;

  UpdateNoteIngredientEvent({required this.notes});
}

class UpdatePriceIngredientEvent extends IngredientEvent {
  double price;

  UpdatePriceIngredientEvent({required this.price});
}

class UpdateCostIngredientEvent extends IngredientEvent {
  double cost;

  UpdateCostIngredientEvent({required this.cost});
}

class UpodateTypeIngredientEvent extends IngredientEvent {
  String type;

  UpodateTypeIngredientEvent({required this.type});
}

class AddNewIngredient extends IngredientEvent {
  Ingredient ingredient;

  AddNewIngredient({required this.ingredient});
}

class findAllIngredient extends IngredientEvent {
   
   const findAllIngredient();

}

class removeIngredientById extends IngredientEvent {

  int id;

  removeIngredientById({required this.id});

}

class resetForm extends IngredientEvent {
  
}
