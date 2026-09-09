import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';

class LeftOperativePasnel extends StatefulWidget {
  const LeftOperativePasnel({super.key});

  @override
  State<LeftOperativePasnel> createState() => _LeftOperativePasnelState();
}

class _LeftOperativePasnelState extends State<LeftOperativePasnel> {
  @override
  Widget build(BuildContext context) {
    return ClipRect(

      child: Container(
           
        decoration: BoxDecoration(
          color: Themecolor.panel,
          border: Border(right: BorderSide(color: Themecolor.containerBorder, width: 0.8))
        ),
      
        child: Column(          
           children: [

           ],
        ),
      ),
    );
  }
}