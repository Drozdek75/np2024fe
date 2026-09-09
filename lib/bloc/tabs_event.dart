part of 'tabs_bloc.dart';

@immutable
sealed class TabsEvent {}

class addTab extends TabsEvent {
   TabsModel tab;

   addTab({required this.tab});

  

}

class removeTab extends TabsEvent {
  int id;
  removeTab({required this.id});
}

class listTabs extends TabsEvent {
  
}


class TabChangeEvent extends TabsEvent {
  
  Widget content;
  int key;

  TabChangeEvent({required this.content, required this.key});
}

class TabClosedEvent extends TabsEvent {

  int key;

  TabClosedEvent({required this.key});
}
