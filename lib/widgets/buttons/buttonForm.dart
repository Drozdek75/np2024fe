import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:main_button/main_button.dart';
import 'package:np2026fe/bloc/ingredient_type_bloc.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';

class buttonForm extends StatelessWidget {
  Function evt;
  String label;
  bool data;
  bool enabled = false;
  TextEditingController? control;
  Map<String, bool> dirty;
  buttonForm({
    super.key,
    this.control,
    required this.evt,
    required this.label,
    required this.data,
    required this.dirty,
  });

  @override
  Widget build(BuildContext context) {
    

    print('***${BlocProvider.of<IngredientTypeBloc>(context).isFormValid()}');

    if (label == 'Salva' && data) {
      enabled = true;
      if(dirty.containsValue(true)) {
        enabled = true;
      }
      else{
        if(control!.text != '') {
        enabled=false;
      }}
    }

    if(label =='Salva' && control!.text != '') {
      print('DENTRO');
      if(dirty.containsValue(true)) {
        print('dirty: $dirty ----> $dirty');
       enabled=true;
      }
       else {
        enabled = false;
       }
    }
   

    


    return MainButton(
      backgroundColor: Colors.blue,
      width: 80,
      height: 40,
      label: label,
      labelStyle: fontSys.buttonLabel,
      disableColor: Themecolor.containerBorder,
      onPressed: (label == 'Resetta')
          ? () {
              evt();
            }
          : (enabled)
          ? () {
              evt(control!.text.isNotEmpty);
            }
          : null,
    );
  }
}
