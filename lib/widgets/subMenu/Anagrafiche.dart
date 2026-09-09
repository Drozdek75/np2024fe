import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/widgets/subMenu/ItemSubMenu.dart';

class Anagrafiche extends StatelessWidget {
  Function fnc;
   Anagrafiche({super.key, required this.fnc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 7, bottom: 7),
                    width: 270,
                   // height: 200,
                    decoration: BoxDecoration(
                       color: Themecolor.panel,
                       border: Border.all(width: 0.3, color: const Color.fromARGB(255, 116, 116, 116))

                    ),
                    child: Column(
                      children: [
                          ItemSubMenu(label: 'Tipologie ingredienti', shortcuts: '', fnc: fnc,),
                          ItemSubMenu(label: 'Clienti', shortcuts: 'Ctrl+C', fnc: fnc,),
                          ItemSubMenu(label: 'Prodotti', shortcuts: 'Ctrl+P', fnc: fnc,),
                          ItemSubMenu(label: 'Ingredienti', shortcuts: 'Ctrl+I',fnc: fnc,)
                      ],
                    )
                  );
  }
}