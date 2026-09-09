import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rxdart/subjects.dart';

part 'menu_principal_event.dart';
part 'menu_principal_state.dart';

class MenuPrincipalBloc extends Bloc<MenuPrincipalEvent, MenuPrincipalState> {
  final BehaviorSubject<Map<String, dynamic>> _param = BehaviorSubject<Map<String, dynamic>>.seeded({'dx':0, 'dy':0, 'menu_sel': -1});
  Stream<Map<String, dynamic>> get param_strm => _param.stream;
 

  MenuPrincipalBloc() : super(MenuPrincipalInitial()) {
    on<MenuPrincipalEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<MenuPrincipalReset>((event, emit) {
      emit(MenuPrincipalResetState(key: DateTime.now().millisecondsSinceEpoch));
    });

    on<menuPrincipalDispose>((event, emit) {
      emit(
        MenuPrincipalDisposeState(
          status: event.status,
          key: DateTime.now().millisecondsSinceEpoch,
        ),
      );
    });

    on<meunPrincipalChange>((event, emit) {
      setMenuOption(event.dx, event.dy, event.menu_sel);
    });
  }

  void setMenuOption(double dx, double dy, int menu_sel) {
     _param.sink.add({'dx': dx, 'dy': dy, 'menu_sel': menu_sel});
  }

  Map<String, dynamic> getMenuOption() {
   return _param.value;
  }

  int get getMenuSelection => _param.value['menu_sel'];

 

  
}
