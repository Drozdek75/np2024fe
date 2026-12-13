part of 'tabs_bloc.dart';

@immutable
sealed class TabsState extends Equatable {
  List<TabsModel> tabs = [];
}

final class TabsInitial extends TabsState {
  @override
  List<TabsModel> tabs = [];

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
  String tab;

  TabAdded({required this.tab});

  @override
  // TODO: implement props
  List<Object?> get props => [tab];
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
