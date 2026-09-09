part of 'menu_principal_bloc.dart';

sealed class MenuPrincipalState extends Equatable {
  const MenuPrincipalState();
  
  @override
  List<Object> get props => [];
}

final class MenuPrincipalInitial extends MenuPrincipalState {}

final class MenuPrincipalResetState extends MenuPrincipalState {

   int key;

   MenuPrincipalResetState({required this.key});

    @override
  List<Object> get props => [key];

}

class MenuPrincipalDisposeState extends MenuPrincipalState {

  int status;
  int key;

  MenuPrincipalDisposeState({required this.status, required this.key});

    @override
  List<Object> get props => [status, key];
}
