import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:np2026fe/models/ingredients/Ingredient.dart';
import 'package:np2026fe/models/ingredients/IngredientType.dart';
import 'package:np2026fe/repositories/ingredients_repository/IngredientRepository.dart';
import 'package:np2026fe/repositories/ingredients_repository/typeRepository.dart';
import 'package:np2026fe/services/IngredientService.dart';
import 'package:rxdart/subjects.dart';

part 'ingredient_event.dart';
part 'ingredient_state.dart';

class IngredientBloc extends Bloc<IngredientEvent, IngredientState> {
  final BehaviorSubject<int> _id_bs = BehaviorSubject<int>.seeded(-1);
  Stream<int> get id_stream => _id_bs.stream;
  final BehaviorSubject<String> _name_bs = BehaviorSubject<String>.seeded('');
  Stream<String> get name_stream => _name_bs.stream;
  final BehaviorSubject<String> _description_bs =
      BehaviorSubject<String>.seeded('');
  Stream<String> get description_stream => _description_bs.stream;
  final BehaviorSubject<double> _price_bs = BehaviorSubject<double>.seeded(0.0);
  Stream<double> get price_stream => _price_bs.stream;
  final BehaviorSubject<double> _cost_bs = BehaviorSubject<double>.seeded(0.0);
  Stream<double> get cost_stream => _cost_bs.stream;
  final BehaviorSubject<String> _notes_bs = BehaviorSubject<String>.seeded('');
  Stream<String> get notes_stream => _notes_bs.stream;
  final BehaviorSubject<String> _type = BehaviorSubject<String>();
  Stream<String> get type_stream => _type.stream;
  final BehaviorSubject<bool> _validate = BehaviorSubject<bool>.seeded(false);
  Stream<bool> get validate_stream => _validate.stream;
  List<bool> requiredSituation = [false, false, false];

  TypeRepository typeRepo;
  IngredientRepository ingredientRepo;

  IngredientBloc({required this.typeRepo, required this.ingredientRepo}) : super(IngredientInitial()) {
    _validate.addError('valore richiesto');
    on<IngredientEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<UpdateNameIngredientEvent>((event, emit) {
      if(event.name.isNotEmpty) {
      _name_bs.sink.add(event.name);
      }
      else {
        _name_bs.sink.addError('valore richiesto');
      }
      nameCtrl();
      validateForm();
    });

    on<UpdatePriceIngredientEvent>((event, emit) {
      updatePrice(event.price);
      priceCtrl();
      validateForm();
    });

    on<UpodateTypeIngredientEvent>((event, emit) {
      updateType(event.type);
      typeCtrl();
      validateForm();
    });

    on<AddNewIngredient>((event, emit) async{
       await ingredientRepo.addNewEntity(event.ingredient);
       emit(IngredientSave());
        List<Ingredient> lstIngredient = await ingredientRepo.findAll();        
       emit(IngredientLoad(lst: lstIngredient, key: DateTime.now().millisecondsSinceEpoch));
       
    },);

    on<findAllIngredient>((event, emit) async{
       List<Ingredient> lstIngredient = await ingredientRepo.findAll();        
       emit(IngredientLoad(lst: lstIngredient, key: DateTime.now().millisecondsSinceEpoch));
    },);

    on<removeIngredientById>((event, emit) async {
       await ingredientRepo.removeById(event.id);  
       List<Ingredient> lstIngredient = await ingredientRepo.findAll();        
       emit(IngredientLoad(lst: lstIngredient, key: DateTime.now().millisecondsSinceEpoch));            
    },);

    on<resetForm>((event, emit) {
      // emit(IngredientResetFormState(key: DateTime.now().millisecondsSinceEpoch));
    },);

  }

  void nameCtrl() {
    requiredSituation[0] = _name_bs.value.isNotEmpty;
  }

  void priceCtrl() {
    requiredSituation[1] = _price_bs.value != 0;
  }

  void typeCtrl() {   
    print('type: ${_type.value}');
    requiredSituation[2] = _type.value != 'tipologia';
  }

  void validateForm() async {
     if(requiredSituation.contains(false)) {
      _validate.sink.addError('campi mancanti');
     }
     else {
      _validate.sink.add(true);
     }
  }

  void updateType(String type) {
    if (type != 'tipologia') {     
      _type.sink.add(type);
    } else {
      _type.sink.add('tipologia');
    }

    
  }

  void updatePrice(double value) {
    print('is number $value');
    if (value.isNaN) {
      print('is not a number');
      _price_bs.sink.addError('richiesto valore numerico');
    } else {
      _price_bs.add(value);
    }
  }




}
