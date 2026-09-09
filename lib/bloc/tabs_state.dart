part of 'tabs_bloc.dart';

@immutable
sealed class TabsState extends Equatable {

  List<TabsModel> tabs=[];
}

final class TabsInitial extends TabsState {

  @override
  List<TabsModel> tabs=[];

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class TabsLoaded extends TabsState {

   int key;

   TabsLoaded({required this.key});
   
     @override
     // TODO: implement props
     List<Object?> get props => [key];

   
}

class TabAdded extends TabsState {
  int key;
  @override
  List<TabsModel> tabs;
  Widget content;
  TabAdded({required this.key, required this.tabs, required this.content});

  
  @override
  // TODO: implement props
  List<Object?> get props => [key];

}


class TabChange extends TabsState {

    int key;
    Widget content;
    @override
  List<TabsModel> tabs;

    TabChange({required this.content, required this.key, required this.tabs});
  

  @override
  // TODO: implement props
  List<Object?> get props => [key];

}
