import 'package:flutter/material.dart';
import 'package:np2026fe/dialog/alertDirtyForm.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';

class menuBarCenter extends StatelessWidget {

  Stream checkStream;
  Function deletes;

  menuBarCenter({super.key, required this.checkStream, required this.deletes});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 17),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Themecolor.containerBorder, width: 0.6),
        ),
        color: const Color.fromARGB(255, 41, 41, 41),
      ),
      width: 40,
      height: MediaQuery.of(context).size.height - 145,
      child: StreamBuilder(
        stream: checkStream,
        builder: (context, snap) {
          return Column(
            children: [
              GestureDetector(
                onTap: (snap.hasData? snap.data as List<int>: []).length > 0? () {
                   deletes(snap.data, context);
                }: null,
                child: MouseRegion(
                  onEnter: (event) {
                  /*  setState(() {
                      delete_btn_sel = true;
                    });*/
                  },
                  onExit: (event) {
                 /*   setState(() {
                      delete_btn_sel = false;
                    });*/
                  },
                  child: Image.asset(
                    'assets/images/delete.png',
                    color: (snap.hasData? snap.data as List<int>: []).length > 0 ?  Colors.white: const Color.fromARGB(255, 138, 138, 138),
                    scale: 1.1,
                  ),
                ),
              ),


              SizedBox(height: 15),
              Image.asset(
                'assets/images/backup.png',
                color: Colors.white,
                scale: 1.1,
              ),
              SizedBox(height: 15),
              Image.asset(
                'assets/images/dbupload.png',
                color: Colors.white,
                scale: 1.1,
              ),
              SizedBox(height: 15),
              Image.asset(
                'assets/images/search.png',
                color: Colors.white,
                scale: 1.1,
              ),
              SizedBox(height: 15),
              Image.asset(
                'assets/images/filter.png',
                color: Colors.white,
                scale: 1.1,
              ),
              SizedBox(height: 15),
              Image.asset(
                'assets/images/undo.png',
                color: Colors.white,
                scale: 1.1,
              ),
              SizedBox(height: 15),
              Image.asset(
                'assets/images/redo.png',
                color: Colors.white,
                scale: 1.1,
              ),
            ],
          );
        }
      ),
    );
  }
}
