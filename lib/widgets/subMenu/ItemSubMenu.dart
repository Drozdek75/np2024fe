import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/menu_principal_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/models/tabs/tabsModel.dart';
import 'package:np2026fe/routes/staticRoute.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';

class ItemSubMenu extends StatefulWidget {
  String label;
  String shortcuts;
  Function fnc;

  ItemSubMenu({
    super.key,
    required this.label,
    required this.shortcuts,
    required this.fnc,
  });

  @override
  State<ItemSubMenu> createState() => _ItemSubMenuState();
}

class _ItemSubMenuState extends State<ItemSubMenu> {
  bool sel = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (event) {
        setState(() {
          sel = true;
        });
      },
      onExit: (event) {
        setState(() {
          sel = false;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                //  print('cliccato ${widget.label}');
                  widget.fnc();
                  context.read<MenuPrincipalBloc>().add(menuPrincipalDispose(status: -1));
                  BlocProvider.of<TabsBloc>(context).add(
                    addTab(
                      tab: TabsModel(
                        id: DateTime.now().millisecondsSinceEpoch,
                        content: staticRoute.routeSys[widget.label],
                        status: 1,
                        title: widget.label,
                        selected: true,
                        icon: Icons.architecture_sharp,
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Text(
                      widget.label,
                      style: sel? fontSys.subMenuSel : fontSys.subMenu,
                    ),
                  ],
                ),
              ),
            ),

            Row(
              children: [Text(widget.shortcuts, style: sel? fontSys.shortcutsMenuSel: fontSys.shortcutsMenu)],
            ),
          ],
        ),
      ),
    );
  }
}
