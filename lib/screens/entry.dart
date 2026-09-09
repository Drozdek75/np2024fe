import 'dart:core';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/menu_principal_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/widgets/TitleBar.dart';
import 'package:np2026fe/widgets/centerOperativePanel/centerPanelOperative.dart';
import 'package:np2026fe/widgets/leftContainerMenu/leftContainerIconsMenu.dart';
import 'package:np2026fe/widgets/leftPanel/leftOperativePanel.dart';
import 'package:np2026fe/widgets/rightPanel/rightPanelOperative.dart';
import 'package:np2026fe/widgets/subMenu/Anagrafiche.dart';
import 'package:np2026fe/widgets/subMenu/FileMenu.dart';
import 'package:panes/panes.dart';

class EntryPoint extends StatefulWidget {
  const EntryPoint({super.key});

  String get message => '';

  @override
  State<EntryPoint> createState() => _EntryPointState();
}

class _EntryPointState extends State<EntryPoint> {
  Widget content = Text('');
  late final IdeController _ideController;
  double x_menu = -1;
  double y_menu = -1;
  int index_menu = -1;

  @override
  void initState() {
    print('INIT STATE');
    // TODO: implement initState
    _ideController = IdeController(
      leftMaxSize: PaneSize.pixel(400),
      leftMinSize: PaneSize.pixel(300),
      leftSize: PaneSize.pixel(400),
      rightMaxSize: PaneSize.pixel(300),
      rightMinSize: PaneSize.pixel(150),
      rightSize: PaneSize.pixel(200),
      // bottomMaxSize: PaneSize.pixel(480),
      bottomVisible: false,
      bottomSize: PaneSize.pixel(0),
    );
    // Show panels by default
    _ideController.rootController.show(IdePane.right.id);
    _ideController.centerController.show(IdePane.bottom.id);
  }

  void Function;
  void subMenuOpen(double x, double y, int index) {    
    setState(() {
      index_menu = index;
      x_menu = x;
      y_menu = y + 24;
    });
  }

  void Function2;
  void resetMenu() {
   /* setState(() {
      index_menu = -1;
    });*/
  }

  @override
  void dispose() {
    _ideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
         //  resetMenu();
        //BlocProvider.of<MenuPrincipalBloc>(context).add(MenuPrincipalReset());
        context.read<MenuPrincipalBloc>().add(meunPrincipalChange(dx: 0, dy: 0, menu_sel: -1));
      },
      child: PaneTheme(
        data: const PaneThemeData(
          resizerColor: Colors.transparent,
          //resizerHoverColor: Themecolor.accent,
          // Demonstrates keyboard accessibility focus color
          //resizerFocusedColor: Themecolor.accentHover,
          resizerThickness: 3,
          resizerHitTestThickness: 1.3,
          tabHeaderColor: Themecolor.panel,
          tabBackground: Themecolor.panelBorder,
          tabSelectedBackground: Themecolor.panel,
          tabLabelColor: Themecolor.textMuted,
          tabSelectedLabelColor: Themecolor.text,
        ),
        child: Scaffold(
          backgroundColor: Themecolor.panelBorder,
          body: Stack(
            children: [
              BlocListener<TabsBloc, TabsState>(
                listener: (context, state) {
                  // TODO: implement listener
                  if (state is TabAdded) {
                    setState(() {
                      content = state.content;
                    });
                    if (state is TabChange) {
                      setState(() {
                        content = state.content;
                      });
                    }
                  }
                },
                child: Container(
                  color: Themecolor.panelBorder,

                  child: Column(
                    children: [
                      TitleBar(subMenuOpen: subMenuOpen, resetMenu: resetMenu),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                          child: Row(
                            children: [
                              leftContainerMenuIcon(),
                              Expanded(
                                child: IdeLayout(
                                  onSizeChanged: (pane, size) {
                                    print('id: $pane');
                                  },
                                  controller: _ideController,

                                  leftPanelBuilder: (context) =>
                                      LeftOperativePasnel(),
                                  rightPanelBuilder: (context) =>
                                      RightPanelOperative(),
                                  
                                  centerBuilder: (context) =>
                                      CenterOperativePanel(content: content),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 34, 34, 34),
                    border: Border(
                      top: BorderSide(
                        color: Themecolor.containerBorder,
                        width: 0.5,
                      ),
                    ),
                  ),
                  height: 25,
                  width: MediaQuery.of(context).size.width,

                  child: Row(children: [Text('')]),
                ),
              ),

                
                   StreamBuilder(
                     stream: context.read<MenuPrincipalBloc>().param_strm,
                     builder: (context, asyncSnapshot) {
                     print(asyncSnapshot.data);
                      double dxv=0;
                      double dyv=0;
                      int menuSel = -1;

                      if(asyncSnapshot.hasData) {
                      asyncSnapshot.data?.forEach((key, value) {
                          switch(key) {
                            case 'dx':
                               dxv = double.parse(value.toString());
                               return;
                            case 'dy':
                                dyv = double.parse(value.toString());
                                return;
                            case 'menu_sel':
                                menuSel = value;
                                return;
                          }
                      },);}


                       
                       return Visibility(
                        visible: menuSel != -1,
                        child: Positioned(
                          top: double.parse(dyv.toString()),
                          left: double.parse(dxv.toString()),
                          child: getMenuByIndex(menuSel),
                        ),
                                         
                                         
                       );
                     }
                   )
              
            ],
          ),
        ),
      ),
    );
  }

  Widget getMenuByIndex(int index) {
    switch (index) {
      case 1:
        return GestureDetector(child: FileMenu(fnc: resetMenu));
      case 2:
        return Anagrafiche(fnc: resetMenu);
    }
    return Text('');
  }
}
