import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:np2026fe/models/ingredients/IngredientType.dart';
import 'package:np2026fe/repositories/ingredients_repository/typeRepository.dart';
import 'package:rxdart/rxdart.dart';

part 'ingredient_type_event.dart';
part 'ingredient_type_state.dart';

class IngredientTypeBloc
    extends Bloc<IngredientTypeEvent, IngredientTypeState> {
  TypeRepository typeRepo;
  final BehaviorSubject<String> _nome_bs = BehaviorSubject<String>.seeded('');
  final BehaviorSubject<String> _note_bs = BehaviorSubject<String>.seeded('');

  final BehaviorSubject<bool> _form_val = BehaviorSubject<bool>.seeded(false);
  Stream<String> get nome_stream => _nome_bs.stream;
  Stream<String> get note_stream => _note_bs.stream;
  Stream<bool> get form_valid => _form_val.stream;
  Map<String, bool> dirtyFields = {'nome': false, 'note': false};

  IngredientTypeBloc({required this.typeRepo})
    : super(IngredientTypeInitial()) {
    on<IngredientTypeEvent>((event, emit) {
      // TODO: implement event handler
    });

    //aggiunta nuova tipologia ingrediente
    on<IngredientTypeAddNew>((event, emit) async {
      print('inside a add new type');
      await typeRepo.addNewType(event.ing);
      emit(
        IngredientTypeAddNewState(
          key: DateTime.now().millisecondsSinceEpoch,
          ingredients: await typeRepo.getAllIngredientType(),
        ),
      );
       List<IngredientType> data = await typeRepo.getAllIngredientType();
       emit(IngredientTypeLoadState(key: DateTime.now().millisecondsSinceEpoch, data: data));
    });

    on<IngredientTypeLoad>((event, emit) async {
      List<IngredientType> data = await typeRepo.getAllIngredientType();
      print(data);
      emit(
        IngredientTypeLoadState(
          key: DateTime.now().millisecondsSinceEpoch,
          data: data,
        ),
      );
    });

    on<IngredientTypeSetNome>((event, emit) {
      updateName(event.nome);
    });

    on<IngredientTypeSetNote>((event, emit) {
      updateNote(event.note);
    });

    on<IngredientTypeDelete>((event, emit) async {
      await typeRepo.removeIngredientType(event.id);
      List<IngredientType> data = await typeRepo.getAllIngredientType();
      emit(
        IngredientTypeLoadState(
          key: DateTime.now().millisecondsSinceEpoch,
          data: data,
        ),
      );
    });
  }

  void setDirtyFields(String field, bool value) {
    dirtyFields[field] = value;
    print('dirty fields set: $getDirtyFields');
  }

  bool isFormValid() {
    return (_form_val.value && !getDirtyFields.containsValue(true));
  }

  Map<String, bool> get getDirtyFields => dirtyFields;

  void resetForm() {
    _nome_bs.sink.add('');
    _note_bs.sink.add('');
    _form_val.sink.add(false);
  }

  void updateNote(String value) {
    _note_bs.add(value);
    if (_nome_bs.value.isNotEmpty) {
      _form_val.sink.add(true);
    } else {
      _form_val.sink.add(false);
    }
  }

  void updateName(String value) {
    if (value.isEmpty) {
      _nome_bs.addError('valore richiesto');
      _form_val.sink.add(false);
    } else {
      _nome_bs.add(value);
      _form_val.sink.add(true);
    }
  }

  Future<List<IngredientType>> getTypeByName(String name) async {
    List<IngredientType> ret = [];
    List<IngredientType> data = await typeRepo.getAllIngredientType();
    for (var element in data) {
      if (element.name == name) {
        ret.add(element);
      }
    }
    return ret;
  }
}
