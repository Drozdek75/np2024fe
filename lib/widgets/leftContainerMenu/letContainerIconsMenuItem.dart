import 'package:flutter/material.dart';

class leftContainerOcpnsMenuItem extends StatefulWidget {
  IconData icon;
  int index;
  String label;

  leftContainerOcpnsMenuItem({
    super.key,
    required this.icon,
    required this.index,
    required this.label,
  });

  @override
  State<leftContainerOcpnsMenuItem> createState() =>
      _leftContainerOcpnsMenuItemState();
}

class _leftContainerOcpnsMenuItemState
    extends State<leftContainerOcpnsMenuItem> {
  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.label,
      child: InkWell(
        onTap: () {
            print(widget.index);

        },
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: EdgeInsetsGeometry.all(6),
          child: Icon(widget.icon, color: const Color.fromARGB(255, 121, 121, 121),) 
          
        ),
      ),
    );
  }
}
