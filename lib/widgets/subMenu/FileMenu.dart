import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/widgets/subMenu/ItemSubMenu.dart';

class FileMenu extends StatelessWidget {
  late Function fnc;
   FileMenu({super.key, required this.fnc});

  @override
  Widget build(BuildContext context) {
    return Container(
    
      padding: EdgeInsets.only(top: 7, bottom: 7),
      width: 270,
      // height: 200,
      decoration: BoxDecoration(
        color: Themecolor.panel,
        border: Border.all(
          width: 0.3,
          color: const Color.fromARGB(255, 116, 116, 116),
        ),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              print('okkkkk');
            },
            child: ItemSubMenu(label: 'Preferenze', shortcuts: 'F1', fnc: fnc,)),
          ItemSubMenu(label: 'Salva sessione', shortcuts: 'F2', fnc: fnc,),
          ItemSubMenu(label: 'Congela già pagati', shortcuts: 'F3', fnc: fnc,),
          ItemSubMenu(label: 'Esci', shortcuts: '', fnc: fnc,),
        ],
      ),
    );
  }
}
