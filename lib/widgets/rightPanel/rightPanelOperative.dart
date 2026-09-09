import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';

class RightPanelOperative extends StatefulWidget {
  const RightPanelOperative({super.key});

  @override
  State<RightPanelOperative> createState() => _RightPanelOperativeState();
}

class _RightPanelOperativeState extends State<RightPanelOperative> {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: Container(
        
        decoration: BoxDecoration(          
          color: Themecolor.panel,
          border: Border(left: BorderSide(color: Themecolor.containerBorder, width: 0.8)),
          
        ),
        child: Column(
          children: [

          ],
        ),
      ),
    );
  }
}