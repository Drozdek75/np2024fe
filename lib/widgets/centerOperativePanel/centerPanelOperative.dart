import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/menu_principal_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/widgets/centerOperativePanel/TabsPanel.dart';

class CenterOperativePanel extends StatefulWidget {
  Widget content;
  CenterOperativePanel({super.key, required this.content});

  @override
  State<CenterOperativePanel> createState() => _CenterOperativePanelState();
}

class _CenterOperativePanelState extends State<CenterOperativePanel> {
  @override
  Widget build(BuildContext context) {
    return
      BlocListener<TabsBloc, TabsState>(
        listener: (context, state) {
          // TODO: implement listener
          if(state is TabChange) {        
            print('stato arrivato: ${state.key}');

               setState(() {
                 widget.content = state.content;
          
               });      
               
          }
        },
        child: GestureDetector(
          onTap: () {
           context.read<MenuPrincipalBloc>().add(meunPrincipalChange(dx: 0, dy: 0, menu_sel: -1));
          },
          child: Container(
            padding: EdgeInsets.all(0),
            decoration: BoxDecoration(
              color: Themecolor.panelBorder,
              border: Border.all(color: Themecolor.panelBorder, width: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [Expanded(child: TabsPanel())]),
                Expanded(child: widget.content),
              ],
            ),
          
                ),
        ),
    );
  }
}
