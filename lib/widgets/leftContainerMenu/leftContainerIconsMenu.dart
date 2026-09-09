import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/widgets/leftContainerMenu/letContainerIconsMenuItem.dart';

class leftContainerMenuIcon extends StatefulWidget {
  const leftContainerMenuIcon({super.key});

  @override
  State<leftContainerMenuIcon> createState() => _leftContainerMenuIconState();
}

class _leftContainerMenuIconState extends State<leftContainerMenuIcon> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      width: 44,
      decoration: BoxDecoration(
        color: Themecolor.panel,
        border: Border.all(color: Themecolor.border, width: 0.5),
      ),
       child: Column(
        children: [
          leftContainerOcpnsMenuItem(label:'impostazioni', icon: Icons.settings , index: 1),
          leftContainerOcpnsMenuItem(label:'andamento', icon: Icons.bar_chart, index: 1),
          leftContainerOcpnsMenuItem(label:'estensioni', icon: Icons.cloud_download, index: 1),


       //   _navRailItem(Icons.search, 1, 'Search'),
      //    _navRailItem(Icons.account_tree_outlined, 2, 'Git'),
       //   _navRailItem(Icons.play_arrow_outlined, 3, 'Run'),
          const Spacer(),
        //  _navRailItem(Icons.settings_outlined, 5, 'Settings'),
        ],
      ),
    );
  }
}