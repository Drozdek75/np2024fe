import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:np2026fe/models/tabs/tabsModel.dart';

part 'tabs_event.dart';
part 'tabs_state.dart';

class TabsBloc extends Bloc<TabsEvent, TabsState> {
  List<TabsModel> listTabs = [];

  TabsBloc() : super(TabsInitial()) {
    on<TabsEvent>((event, emit) {
      emit(TabsInitial());
    });

    on<addTab>((event, emit) async {
      emit(TabAdded(tab: "tab"));
    });

    on<TabChangeEvent>((event, emit) {
      setSelectedMassive();
      for (var element in listTabs) {
        if (element.id == event.key) {
          element.selected = true;
        }
      }
      emit(TabChange(content: event.content, key: event.key, tabs: listTabs));
    });

    on<TabClosedEvent>((event, emit) async {
      await tabRemove(event.key);

      if (listTabs.isNotEmpty) {
        listTabs.first.selected = true;
        emit(
          TabChange(
            content: listTabs.first.content,
            key: listTabs.first.id,
            tabs: listTabs,
          ),
        );
      } else {
        print('list is empty');
        emit(TabChange(content: Text(''), key: -1, tabs: []));
      
      }
    });
  }

  Future<bool> tabExsist(TabsModel tab) async {
    bool ret = false;
    for (var E in listTabs) {
      if (E.title == tab.title) {
        ret = true;
      }
    }

    return ret;
  }

  Future<void> tabRemove(int key) async {
    for (int i = 0; i < listTabs.length; i++) {
      if (listTabs[i].id == key) {
        listTabs.removeAt(i);
      }
    }
  }

  Future<void> setSelectedMassive() async {
    for (var element in listTabs) {
      element.selected = false;
    }
  }

  Future<void> setSelectedByTitle(String title) async {
    for (var element in listTabs) {
      if (element.title == title) {
        element.selected = true;
      } else {
        element.selected = false;
      }
    }
  }

  Future<bool> setTabsSelectd(int index) async {
    print('--->$index');
    for (var element in listTabs) {
      print('id: ${element.id} - ${element.selected}');
      if (element.id == index) {
        element.selected = true;
      } else {
        element.selected = false;
      }
    }

    return true;
  }
}
