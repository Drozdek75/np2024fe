import 'package:flutter/material.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';

class intensionDataTable extends StatefulWidget {

  String title;
 intensionDataTable({super.key, required this.title});

  @override
  State<intensionDataTable> createState() => _intensionDataTableState();
}

class _intensionDataTableState extends State<intensionDataTable> {
  @override
  Widget build(BuildContext context) {
    return  Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Themecolor.containerBorder,
                        width: 0.6,
                      ),
                    ),
                  ),

                  height: 55,
                  child: Row(
                    children: [
                      SizedBox(width: 8,),
                      Expanded(
                        child: Text(
                        widget.title,
                          style: fontSys.titleFrame,
                        ),
                      ),
                      SingleChildScrollView(
                        child: Container(
                          padding: EdgeInsets.only(right: 15),
                          child: Row(
                            children: [
                              //Image.asset('assets/images/print.png', color: Colors.white,),
                              IconButton(
                                icon: Icon(
                                  Icons.print,
                                  color: Themecolor.icon,
                                  size: 20,
                                ),
                                onPressed: () {},
                              ),
                              SizedBox(width: 12),
                              // Image.asset('assets/images/pdf.png', color: Colors.white, ),
                              Icon(
                                Icons.picture_as_pdf,
                                color: Themecolor.icon,
                                size: 20,
                              ),
                              SizedBox(width: 12),
                              // Image.asset('assets/images/export.png', color: Colors.white,),
                              Icon(
                                Icons.import_export,
                                color: Themecolor.icon,
                                size: 20,
                              ),
                              SizedBox(width: 12),
                              Icon(
                                Icons.drive_file_move_sharp,
                                color: Themecolor.icon,
                                size: 20,
                              ),
                              SizedBox(width: 12),
                              //Image.asset('assets/images/search.png', color: Colors.white,),
                              Icon(
                                Icons.search,
                                color: Themecolor.icon,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),


                
              );
  }
} 