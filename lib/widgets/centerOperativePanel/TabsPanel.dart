import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/models/tabs/tabsModel.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/widgets/centerOperativePanel/ItemTabPanel.dart';

class TabsPanel extends StatefulWidget {
  const TabsPanel({super.key});

  @override
  State<TabsPanel> createState() => _TabsPanelState();
}

class _TabsPanelState extends State<TabsPanel> {
  List<TabsModel> tabs = [];
  final ScrollController _controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      thumbColor: Colors.blue,
      scrollbarOrientation: ScrollbarOrientation.bottom,
      controller: _controller,
      interactive: true,
      thickness: 2,

      // thumbVisibility: true,
      trackVisibility: true,

      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: Themecolor.panel,
         // border: Border(bottom: BorderSide(color: Themecolor.containerBorder)),
        ),
        child: SingleChildScrollView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          child: BlocBuilder<TabsBloc, TabsState>(
            builder: (context, state) {
              if(state is TabAdded || state is TabChange) {
              return Row(
                children: state.tabs.map((item) {
                  return GestureDetector(
                    onTap: () {
                        context.read<TabsBloc>().add(TabChangeEvent(content: item.content, key: item.id));                      
                    },
                    child: ItemTabPanel(
                      model: TabsModel(    
                        id: item.id,                  
                        content: item.content,
                        status: item.status,
                        title: item.title,
                        selected: item.selected,
                        icon: item.icon,
                      ),
                    ),
                  );
                },).toList(),
               
              );
            }
            return Text('');
            },
          ),
        ),
      ),
    );
  }
}
