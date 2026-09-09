import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/ingredient_type_bloc.dart';
import 'package:np2026fe/dialog/alertDirtyForm.dart';
import 'package:np2026fe/models/ingredients/IngredientType.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';
import 'package:main_button/main_button.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:np2026fe/utilities/txtFieldStyle/textFieldStyleResource.dart';
import 'package:np2026fe/widgets/buttons/buttonForm.dart';
import 'package:np2026fe/widgets/dataTableWidgets/intensionDataTable.dart';

class TipologiaIngredienti extends StatefulWidget {
  const TipologiaIngredienti({super.key});

  @override
  State<TipologiaIngredienti> createState() => _TipologiaIngredientiState();
}

class _TipologiaIngredientiState extends State<TipologiaIngredienti> {
  List<int> lstCheck = [];
  List<IngredientType> data = [];
  List<IngredientType> data_init = [];
  bool allCheck = false;
  late FocusNode _focusNode;
  late FocusAttachment _nodeAttachment;
  bool _focused = false;
  int select_index_row = -1;
  ScrollController controller = ScrollController();
  TextEditingController nameController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  TextEditingController idController = TextEditingController();
  bool scrollbarVisible = false;
  bool formDirtyy = false;

  //style variable
  bool delete_btn_sel = false;

  @override
  void initState() {
    _focusNode = FocusNode(debugLabel: 'Button');
    _focusNode.addListener(_handleFocusChange);
    _nodeAttachment = _focusNode.attach(context, onKeyEvent: _handleKeyPress);
    BlocProvider.of<IngredientTypeBloc>(context).add(IngredientTypeLoad());

    /* noteController.addListener(() {
       context.read<IngredientTypeBloc>().updateNote(noteController.text);
    },);
    
    nameController.addListener(() {
       context.read<IngredientTypeBloc>().updateName(nameController.text);
    },);*/
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _nodeAttachment.reparent();

    return GestureDetector(
      onTap: () {
        setState(() {
          if (!formDirtyy) {
            // select_index_row = -1;
            //resetForm();
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(color: Colors.transparent),
        child: BlocListener<IngredientTypeBloc, IngredientTypeState>(
          listener: (context, state) {
            if (state is IngredientTypeLoadState) {
              setState(() {
                data = state.data;
                data_init = state.data;
                setHashData();
              });
            }
            if (state is IngredientTypeAddNewState) {
              setState(() {
                data.clear();
                data.addAll(state.ingredients);
              });
            }
          },
          child: Column(
            children: [
             intensionDataTable(title: 'Tipologia ingredienti',),

              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 400,
                        height: MediaQuery.of(context).size.height - 220,

                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border(
                            right: BorderSide(
                              color: const Color.fromARGB(255, 63, 63, 63),
                              width: 2,
                            ),
                          ),
                        ),
                        padding: EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: idController,
                                    autofocus: true,
                                    enabled: false,
                                    decoration: txtfr.txtf_form(
                                      'ID',
                                      'valore autogenerato',
                                      AsyncSnapshot.nothing(),
                                      ()=>{},
                                      
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: StreamBuilder(
                                    stream: BlocProvider.of<IngredientTypeBloc>(
                                      context,
                                    ).nome_stream,
                                    builder: (context, asyncSnapshot1) {
                                      return TextField(
                                        style: TextStyle(color: Colors.white),
                                        cursorColor: Colors.white,
                                        cursorErrorColor: Colors.white,
                                        onChanged: (value) {
                                          BlocProvider.of<IngredientTypeBloc>(
                                            context,
                                          ).add(
                                            IngredientTypeSetNome(nome: value),
                                          );
                                          if (select_index_row != -1) {
                                            ctrlHashForm('nome');
                                          }
                                        },
                                        controller: nameController,
                                        decoration: txtfr.txtf_form(
                                          'nome',
                                          'valore obbligatorio',
                                          asyncSnapshot1,
                                          ()=>{}
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),

                            Row(
                              children: [
                                Expanded(
                                  child: StreamBuilder(
                                    stream: BlocProvider.of<IngredientTypeBloc>(
                                      context,
                                    ).note_stream,
                                    builder: (context, asyncSnapshot2) {
                                      return TextField(
                                        style: TextStyle(color: Colors.white),
                                        cursorColor: Colors.white,
                                        cursorErrorColor: Colors.white,
                                        onChanged: (value) {
                                          BlocProvider.of<IngredientTypeBloc>(
                                            context,
                                          ).add(
                                            IngredientTypeSetNote(note: value),
                                          );
                                          if (select_index_row != -1) {
                                            ctrlHashForm('note');
                                          }
                                        },
                                        controller: noteController,
                                        decoration: txtfr.txtf_form(
                                          'note',
                                          '',
                                          asyncSnapshot2,
                                          ()=>{}
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      StreamBuilder(
                        stream: BlocProvider.of<IngredientTypeBloc>(
                                    context,
                                  ).form_valid,
                        builder: (context, asyncSnapshot) {
                          return Row(
                            children: [
                              Container(
                            padding: EdgeInsets.only(bottom: 22),
                            height: 57,
                            color: Colors.transparent,
                            width: 400,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                 buttonForm(
                                  evt: resetForm,
                                  label: 'Resetta',
                                  data: true,
                                  dirty: getDirtyFields(),
                                ),
                                 SizedBox(width: 15),
                          
                                buttonForm(
                                      evt: salva,
                                      label: 'Salva',
                                      data: asyncSnapshot.data?? false,
                                      control: idController,
                                      dirty: BlocProvider.of<IngredientTypeBloc>(
                                        context,
                                      ).getDirtyFields,
                                    
                                  
                                ),
                                 SizedBox(width: 15),
                              ],
                            ),
                          
                          ),
                            ],
                          );
                        }
                      )
                       


                   /*   */
                    ],
                  ),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Container(
                              padding: EdgeInsets.only(top: 17),
                              decoration: BoxDecoration(
                                border: Border(
                                  right: BorderSide(
                                    color: Themecolor.containerBorder,
                                    width: 0.6,
                                  ),
                                ),
                                color: const Color.fromARGB(255, 41, 41, 41),
                              ),
                              width: 40,
                              height: MediaQuery.of(context).size.height - 145,
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      List<int> delId = [];
                                      for (var element in lstCheck) {
                                        delId.add(data[element].id!);
                                      }

                                      alertDirtyForm
                                          .showDialogBox(
                                            context,
                                            prt,
                                            'Eliminazione tipologia',
                                            'Vuoi rimuovere ${delId.length == 1 ? 'un' : delId.length} ${delId.length == 1 ? ' elemento' : 'elementi'} dalla lsita? Pulsante conferma per procedere con l''eliminazione',
                                          )
                                          .then((value) {
                                            if (value) {
                                              context
                                                  .read<IngredientTypeBloc>()
                                                  .add(
                                                    IngredientTypeDelete(
                                                      id: delId,
                                                    ),
                                                  );
                                              lstCheck.clear();
                                            }
                                          });
                                    },
                                    child: MouseRegion(
                                      onEnter: (event) {
                                        setState(() {
                                          delete_btn_sel = true;
                                        });
                                      },
                                      onExit: (event) {
                                        setState(() {
                                          delete_btn_sel = false;
                                        });
                                      },
                                      child: Image.asset(
                                        'assets/images/delete.png',
                                        color: delete_btn_sel
                                            ? Colors.blue
                                            : Colors.white,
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
                              ),
                            ),

                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(
                                      left: 0,
                                      right: 0,
                                      top: 0,
                                    ),
                                    width: double.maxFinite,
                                    height:
                                        MediaQuery.of(context).size.height -
                                        188,
                                    color: const Color.fromARGB(
                                      255,
                                      39,
                                      39,
                                      39,
                                    ),
                                    child: GestureDetector(
                                      /*onTap: () {
                                        if (_focused) {
                                          _focusNode.unfocus();
                                        } else {
                                          _focusNode.requestFocus();
                                        }
                                      },*/
                                      child: MouseRegion(
                                        onExit: (event) {
                                          _focusNode.unfocus();
                                        },
                                        child: DataTable2(
                                          // showHeadingCheckBox: true,
                                          //  showCheckboxColumn: true,
                                          isHorizontalScrollBarVisible: true,
                            isVerticalScrollBarVisible: true,
                            dataRowHeight: 50,

                            // isVerticalScrollBarVisible: true,
                            scrollController: controller,
                            showCheckboxColumn: false,

                            //isHorizontalScrollBarVisible: true,
                            columnSpacing: 12,
                            horizontalMargin: 12,
                            border: TableBorder(
                              bottom: BorderSide(
                                color: Themecolor.panelBorder,
                                width: 0.6,
                              ),
                            ),
                            dividerThickness: 0.5,
                            minWidth: 3 * 200,
                                          columns: [
                                            DataColumn2(
                                              fixedWidth: 20,
                                              label: Checkbox(
                                                checkColor: Colors.white,
                                                hoverColor:
                                                    const Color.fromARGB(
                                                      255,
                                                      56,
                                                      56,
                                                      56,
                                                    ),
                                                //  fillColor: WidgetStatePropertyAll<Color>(Colors.blue),
                                                activeColor: Colors.blue,
                                                side: BorderSide(
                                                  color: const Color.fromARGB(
                                                    255,
                                                    194,
                                                    194,
                                                    194,
                                                  ),
                                                  width: 0.6,
                                                ),
                                                onChanged: (value) {
                                                  setState(() {
                                                    lstCheck.clear();
                                                    allCheck = !allCheck;
                                                    if (allCheck) {
                                                      for (
                                                        int i = 0;
                                                        i < 30;
                                                        i++
                                                      ) {
                                                        setState(() {
                                                          lstCheck.add(i);
                                                        });
                                                      }
                                                    }
                                                  });

                                                
                                                },
                                                value: allCheck,
                                              ),
                                              /*Text(
                                                      '',
                                                      style: fontSys.headerTableLabel,
                                                    ),*/
                                            ),

                                            

                                            DataColumn2(
                                              fixedWidth: 90,
                                              label: Text(
                                                'ID',
                                                style: fontSys.headerTableLabel,
                                              ),
                                              size: ColumnSize.L,
                                            ),
                                            DataColumn(
                                              label: Text(
                                                'Nome',
                                                style: fontSys.headerTableLabel,
                                              ),
                                            ),
                                            DataColumn(
                                              label: Text(
                                                'Note',
                                                style: fontSys.headerTableLabel,
                                              ),
                                            ),
                                          ],
                                          rows: List<DataRow>.generate(
                                            data.length,
                                            (index) => DataRow(
                                              onSelectChanged: (value) async {
                                                if (!BlocProvider.of<
                                                      IngredientTypeBloc
                                                    >(context)
                                                    .getDirtyFields
                                                    .containsValue(true)) {
                                                  if (_focused) {
                                                    _focusNode.unfocus();
                                                  } else {
                                                    _focusNode.requestFocus();
                                                  }

                                                  BlocProvider.of<
                                                        IngredientTypeBloc
                                                      >(context)
                                                      .resetForm();
                                                  setState(() {
                                                    select_index_row = index;
                                                  });

                                                  setFormField(index);

                                                 
                                                } else {
                                                  alertDirtyForm
                                                      .showDialogBox(
                                                        context,
                                                        prt,
                                                        'Campi modificati',
                                                        'Ci sono campi che sono stati modoficati, salvali con il pulsante conferma.',
                                                      )
                                                      .then((value) {
                                                        if (!value) {
                                                          print('$value');
                                                          resetDirtyFields([
                                                            'nome',
                                                            'note',
                                                          ]);
                                                          BlocProvider.of<
                                                                IngredientTypeBloc
                                                              >(context)
                                                              .resetForm();
                                                          setFormField(index);
                                                          setState(() {
                                                            select_index_row =
                                                                index;
                                                          });
                                                        } else {
                                                          salva(
                                                            idController
                                                                .text
                                                                .isNotEmpty,
                                                          );
                                                        }
                                                      });
                                                }
                                              },

                                              color:
                                                  WidgetStatePropertyAll<Color>(
                                                    //index % 2 == 0
                                                    index == select_index_row
                                                        ? Colors.blue
                                                        : index % 2 == 0
                                                        ? const Color.fromARGB(
                                                            255,
                                                            49,
                                                            49,
                                                            49,
                                                          )
                                                        : Themecolor
                                                              .panelBorder,
                                                  ),
                                              cells: [
                                                DataCell(
                                                  Checkbox(
                                                    fillColor:
                                                        WidgetStatePropertyAll<
                                                          Color
                                                        >(
                                                          Themecolor
                                                              .panelBorder,
                                                        ),
                                                    checkColor: Colors.white,
                                                    overlayColor:
                                                        WidgetStatePropertyAll<
                                                          Color
                                                        >(Colors.transparent),

                                                    hoverColor:
                                                        const Color.fromARGB(
                                                          255,
                                                          56,
                                                          56,
                                                          56,
                                                        ),
                                                    //  fillColor: WidgetStatePropertyAll<Color>(Colors.blue),
                                                    activeColor:
                                                        select_index_row != -1
                                                        ? Themecolor.panelBorder
                                                        : Colors.blue,
                                                    side: BorderSide(
                                                      color:
                                                          const Color.fromARGB(
                                                            255,
                                                            194,
                                                            194,
                                                            194,
                                                          ),
                                                      width: 0.6,
                                                    ),
                                                    onChanged: (value) {
                                                      print(
                                                        '$value - $index $lstCheck',
                                                      );
                                                      if (lstCheck.contains(
                                                        index,
                                                      )) {
                                                        setState(() {
                                                          lstCheck.remove(
                                                            index,
                                                          );
                                                        });
                                                      } else {
                                                        setState(() {
                                                          lstCheck.add(index);
                                                        });
                                                      }
                                                    },
                                                    value: lstCheck.contains(
                                                      index,
                                                    ),
                                                  ),
                                                ),
                                                DataCell(
                                                  Text('${data[index].id}', style: fontSys.itemTab,),
                                                ),
                                                DataCell(
                                                  Text(data[index].name, style: fontSys.itemTab,),
                                                ),
                                                DataCell(
                                                  Text('${data[index].note}', style: fontSys.itemTab,),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Themecolor.panel,
                                            border: Border(
                                              top: BorderSide(
                                                color: const Color.fromARGB(
                                                  255,
                                                  75,
                                                  75,
                                                  75,
                                                ),
                                                width: 0.9,
                                              ),
                                            ),
                                          ),
                                          // width: 200,
                                          height: 30,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              SizedBox(width: 20),
                                              Text(
                                                'ultima modifica: ${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}',
                                                style: fontSys.h2label,
                                              ),
                                              SizedBox(width: 20),
                                              Text(
                                                '${lstCheck.length} ${lstCheck.length != 1 ? 'righe' : 'riga'} selezionate su 10',
                                                style: fontSys.subMenu,
                                              ),
                                              SizedBox(width: 20),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),





                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleFocusChange() {
    if (_focusNode.hasFocus != _focused) {
      setState(() {
        _focused = _focusNode.hasFocus;
      });
    }
  }

  void setFormField(int index) {
    idController.text = data[index].id.toString();
    nameController.text = data[index].name;
    noteController.text = data[index].note ?? '';
  }

  void resetForm() {
    idController.text = '';
    nameController.text = '';
    noteController.text = '';
    BlocProvider.of<IngredientTypeBloc>(context).resetForm();
    setState(() {
      select_index_row = -1;
    });
  }

  KeyEventResult _handleKeyPress(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent) {
      debugPrint(
        'Focus node ${node.debugLabel} got key event: ${event.logicalKey}',
      );
      switch (event.logicalKey) {
        case LogicalKeyboardKey.arrowDown:
          debugPrint('Changing color to red.');
          setState(() {
            if (select_index_row < data.length - 1) {
              if (!BlocProvider.of<IngredientTypeBloc>(
                context,
              ).getDirtyFields.containsValue(true)) {
                select_index_row++;
                setFormField(select_index_row);
              }
            }
          });
          return KeyEventResult.handled;
        case LogicalKeyboardKey.arrowUp:
          debugPrint('Changing color to green.');
          setState(() {
            if (select_index_row > 0) {
              if (!BlocProvider.of<IngredientTypeBloc>(
                context,
              ).getDirtyFields.containsValue(true)) {
                select_index_row--;
                setFormField(select_index_row);
              }
            }
          });
          return KeyEventResult.handled;
        case LogicalKeyboardKey.keyB:
          debugPrint('Changing color to blue.');
          setState(() {});
          return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  void setHashData() {
    for (var el in data) {
      el.hash = '${el.name}${el.note}'.hashCode;
    }

    for (var el in data) {
      print(el.hash);
    }
  }

  bool hashEquals(int hashField) {
    return data[select_index_row].hash == hashField;
  }

  void ctrlHashForm(String field) async {
    int flag = 0;
    int h1 = 0, h2 = 0;

    print('field label: $field');
    switch (field) {
      case 'nome':
        if (nameController.text.hashCode !=
            data[select_index_row].name.hashCode) {
          BlocProvider.of<IngredientTypeBloc>(
            context,
          ).setDirtyFields(field, true);
        } else {
          context.read<IngredientTypeBloc>().setDirtyFields(field, false);
        }
        return;

      case 'note':
        if (noteController.text.hashCode !=
            data[select_index_row].note.hashCode) {
          BlocProvider.of<IngredientTypeBloc>(
            context,
          ).setDirtyFields(field, true);
        } else {
          context.read<IngredientTypeBloc>().setDirtyFields(field, false);
        }
        return;
    }
  }

  Map<String, bool> getDirtyFields() {
    return BlocProvider.of<IngredientTypeBloc>(context).getDirtyFields;
  }

  void resetDirtyFields(List<String> fields) {
    for (var element in fields) {
      BlocProvider.of<IngredientTypeBloc>(
        context,
      ).setDirtyFields(element, false);
    }
  }

  void salva(bool status) {
    int id = -1;

    IngredientType ing = IngredientType(
      name: nameController.text,
      note: noteController.text,
    );

    if (status) {
      ing.id = int.parse(idController.text);
    }

    BlocProvider.of<IngredientTypeBloc>(
      context,
    ).add(IngredientTypeAddNew(ing: ing));
    BlocProvider.of<IngredientTypeBloc>(context).resetForm();
    resetForm();
    resetDirtyFields(['nome', 'note']);
  }

  void removeType(List<int> delId) {
    context.read<IngredientTypeBloc>().add(IngredientTypeDelete(id: delId));
    lstCheck.clear();
  }

  void prt() {}
}
