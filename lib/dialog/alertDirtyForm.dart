import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';

class alertDirtyForm {

  

  static Future showDialogBox(BuildContext context, Function evt, String title, String content) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(2)),
          side: BorderSide(width: 0.4, color: Themecolor.containerBorder)

        ),
        title: Text(title),
        content: SizedBox(
          
         // height: 150,
          child: Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(content),
              ],
            ),
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.pop(context, false);
               // Closes the dialog
            },
            child: const Text('Cancella'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text('Conferma'),
          ),
        ],
      );
      
    },
  );
  
}

}