import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/models/tabs/tabsModel.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';

class ItemTabPanel extends StatelessWidget {
  TabsModel model;

  ItemTabPanel({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 37,
      decoration: BoxDecoration(
        color: model.selected ? Themecolor.panelBorder : Colors.transparent,
        border: Border(
          top: BorderSide(
            color: model.selected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(model.icon, color: Colors.blue, size: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              model.title,
              style: model.selected ? fontSys.itemTabSelect : fontSys.itemTab,
            ),
          ),
          model.selected
              ? GestureDetector(
                onTap: () {
                  context.read<TabsBloc>().add(TabClosedEvent(key: model.id));
                },
                child: Icon(Icons.close, size: 10))
              : Text(''),
        ],
      ),
    );
  }
}
