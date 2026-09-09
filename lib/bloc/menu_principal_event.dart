part of 'menu_principal_bloc.dart';

sealed class MenuPrincipalEvent extends Equatable {
  const MenuPrincipalEvent();

  @override
  List<Object> get props => [];
}


class MenuPrincipalReset extends MenuPrincipalEvent {
}

class menuPrincipalDispose extends MenuPrincipalEvent {

  int status;

  menuPrincipalDispose({required this.status});

   @override
  List<Object> get props => [status];

}

class meunPrincipalChange extends MenuPrincipalEvent {

    double dx;
    double dy;
    int menu_sel;

     meunPrincipalChange({required this.dx, required this.dy, required this.menu_sel});

       @override
       List<Object> get props => [dx, dy, menu_sel];
}


