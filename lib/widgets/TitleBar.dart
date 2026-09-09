import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/menu_principal_bloc.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';
import 'package:badges/badges.dart' as badges;

class TitleBar extends StatefulWidget {
  dynamic subMenuOpen;
  Function resetMenu;

  TitleBar({super.key, required this.subMenuOpen, required this.resetMenu});

  @override
  State<TitleBar> createState() => _TitleBarState();
}

class _TitleBarState extends State<TitleBar> {
  int menuSel = -1;
  GlobalKey key_file_menu = GlobalKey();
  GlobalKey key_anagrafiche_menu = GlobalKey();
  double xc = 0, yc = 0;

  @override
  Widget build(BuildContext context) {
    return BlocListener<MenuPrincipalBloc, MenuPrincipalState>(
      listener: (context, state) {
        if (state is MenuPrincipalResetState) {
          //   widget.subMenuReset;
          resetMenu();
        }
        if (state is MenuPrincipalDisposeState) {
          /* setState(() {
            menuSel = state.status;
          });*/
        }
      },
      child: GestureDetector(
        onTap: () {},
        child: Container(
          height: 38,
          color: Themecolor.background,
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              SizedBox(width: 7),
              Icon(Icons.rocket, color: Colors.blue),
              SizedBox(width: 17),

              Expanded(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.read<MenuPrincipalBloc>().add(
                          meunPrincipalChange(dx: xc, dy: yc, menu_sel: 1),
                        );
                        widget.subMenuOpen.call(xc, yc, 1);
                      },

                      child: MouseRegion(
                        onEnter: (event) {
                          print('on enter');
                          RenderBox box =
                              key_file_menu.currentContext!.findRenderObject()
                                  as RenderBox;
                          Offset position = box.localToGlobal(
                            Offset.zero,
                          ); //this is global position
                          // double xc = position.dx;
                          //double yc = position.dy;

                          xc = position.dx;
                          yc = position.dy + 30;

                          if (context
                                  .read<MenuPrincipalBloc>()
                                  .getMenuSelection !=
                              -1) {
                            context.read<MenuPrincipalBloc>().add(
                              meunPrincipalChange(dx: xc, dy: yc, menu_sel: 1),
                            );
                            widget.subMenuOpen.call(xc, yc, 1);
                          }
                        },

                        onExit: (event) {},
                        child: Container(
                          key: key_file_menu,
                          color: menuSel == 1
                              ? const Color.fromARGB(255, 66, 66, 66)
                              : Colors.transparent,
                          padding: EdgeInsets.only(
                            top: 2,
                            bottom: 2,
                            left: 7,
                            right: 7,
                          ),
                          child: Text('File', style: fontSys.itemMenuTab),
                        ),
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        context.read<MenuPrincipalBloc>().add(
                          meunPrincipalChange(dx: xc, dy: yc, menu_sel: 2),
                        );
                      },

                      child: MouseRegion(
                        onEnter: (event) {
                          RenderBox box =
                              key_anagrafiche_menu.currentContext!
                                      .findRenderObject()
                                  as RenderBox;
                          Offset position = box.localToGlobal(
                            Offset.zero,
                          ); //this is global position

                          xc = position.dx;
                          yc = position.dy + 30;

                          if (context
                                  .read<MenuPrincipalBloc>()
                                  .getMenuSelection !=
                              -1) {
                            context.read<MenuPrincipalBloc>().add(
                              meunPrincipalChange(dx: xc, dy: yc, menu_sel: 2),
                            );
                            widget.subMenuOpen.call(xc, yc, 2);
                          }
                        },

                        onExit: (event) {},
                        child: Container(
                          key: key_anagrafiche_menu,
                          color: menuSel == 2
                              ? const Color.fromARGB(255, 66, 66, 66)
                              : Colors.transparent,
                          padding: EdgeInsets.only(
                            top: 2,
                            bottom: 2,
                            left: 7,
                            right: 7,
                          ),
                          child: Text(
                            'Anagrafiche',
                            style: fontSys.itemMenuTab,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Row(
                children: [
                  // Image(image: AssetImage('assets/images/notification.png'), color: Colors.white,),
                  badges.Badge(
                    badgeContent: Text(
                      '7',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    showBadge: true,
                    badgeStyle: badges.BadgeStyle(badgeColor: Colors.red),
                    child: Image(
                      image: AssetImage('assets/images/notification.png'),
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              SizedBox(width: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _titleBarAction(IconData icon, String tooltip, VoidCallback? onTap) {
    final isEnabled = onTap != null;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
      ),
    );
  }

  void resetMenu() {
    setState(() {
      menuSel = -1;
    });

    /* widget.subMenuOpen.call(
                  0,
                  0,
                  0,
                ); */
  }
}
