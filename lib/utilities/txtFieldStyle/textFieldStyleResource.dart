import 'package:flutter/material.dart';

class txtfr {
  static InputDecoration txtf_form(String label, String hintText, AsyncSnapshot asyncSnapshot, Function? resetField) {
    return InputDecoration(
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 0.5),
      ),
      focusedErrorBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 0.5),
      ),
      //helperStyle: TextStyle(color: Colors.blue, fontSize: 12, ),
      //helperText: hintText,      
      helper: Align(
        alignment: Alignment.centerRight,
        child: Text(hintText, style: TextStyle(color: Colors.blue, fontSize: 12, ),)
      ),
      errorStyle: TextStyle(
        color: const Color.fromARGB(255, 219, 88, 79),
        fontSize: 15,
      ),
      // err
      errorBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 0.5),
      ),
      disabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 0.5),
      ),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.blue, width: 0.5),
      ),
      border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.blue, width: 0.5)),
      errorText: asyncSnapshot.hasError ? asyncSnapshot.error.toString() : null,
      labelText: label,
      hintText: label,
      hintStyle: TextStyle(
        fontSize: 12,
        color: const Color.fromARGB(255, 187, 187, 187),
      ),     
      suffixIcon: (label=='prezzo' || label == 'costo')? GestureDetector(
        onTap: () {
          resetField!();
        },
        child: Icon(Icons.close, size: 17,)): null,
    );
  }
}
