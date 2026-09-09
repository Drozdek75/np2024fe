import 'package:flutter/material.dart';

class TabsModel {
  int id;
  String title;
  Widget content;
  int status;
  bool selected;
  IconData icon;

  TabsModel({    
    required this.id,
    required this.content,
    required this.status,
    required this.title,
    required this.selected,
    required this.icon,
  });
}
