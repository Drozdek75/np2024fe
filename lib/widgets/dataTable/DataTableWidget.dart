import 'dart:convert';

import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/ingredient_bloc.dart';
import 'package:np2026fe/bloc/ingredient_type_bloc.dart';
import 'package:np2026fe/dialog/alertDirtyForm.dart';
import 'package:np2026fe/models/ingredients/Ingredient.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';
import 'package:np2026fe/widgets/menu_bar/menuBarCenter.dart';
import 'package:panes/panes.dart';
import 'package:rxdart/subjects.dart';

class DataTableWidget<B extends BlocBase<S>, S> extends StatefulWidget {
  FocusNode focusNode;
  ScrollController controller;
  List<dynamic> data;
  String blocSelect = '';
  Function setFormField;
  Function alertDirtyForm;
  Function prt;
  Function resetDirtyFields;
  Function salva;
  Function deletes;
  Function loadForm;
  TextEditingController idController;
  Map<String, Map<String, dynamic>> mapColumn;
  Stream<bool> strm_reset_form;
  BlocWidgetBuilder<S> builder;
  BlocWidgetListener<S> listener;
  
  B? bloc;
 

  //bloc switch

  DataTableWidget({
    super.key,
    required this.focusNode,
    required this.controller,
    required this.data,
    required this.blocSelect,
    required this.setFormField,
    required this.alertDirtyForm,
    required this.prt,
    required this.resetDirtyFields,
    required this.salva,
    required this.idController,
    required this.mapColumn,
    required this.deletes,
    required this.loadForm,
    required this.strm_reset_form,
    required this.builder,
    required this.listener, required BlocProvider<IngredientBloc> bloc
  });

  @override
  _DataTableWidgetState<B, S> createState() => _DataTableWidgetState<B, S>();
}

class _DataTableWidgetState<B extends BlocBase<S>, S> extends State<DataTableWidget> {
  int select_index_row = -1;
  List<int> lstCheck = [];
  bool allCheck = false;
  bool focused = false;
  Map<String, dynamic> mapBloc = {};
  Map<String, bool> checkSelect = {};
  List<int> listCheck = [];
  bool checkAll = false;
  late Stream streamCheck;
  late BehaviorSubject<List<int>> checkSel = BehaviorSubject<List<int>>.seeded(
    [],
  );
  late FocusNode _focusNode;
  late FocusAttachment _nodeAttachment;
  bool _focused = false;
  var blc = [IngredientBloc];

  @override
  void initState() {
    //setBlocCall
    _focusNode = FocusNode(debugLabel: 'Button');
    _focusNode.addListener(_handleFocusChange);
    _nodeAttachment = _focusNode.attach(context, onKeyEvent: _handleKeyPress);
    mapBloc.addEntries(
      {'Ingredient': BlocProvider.of<IngredientBloc>(context)}.entries,
    );
    mapBloc.addEntries(
      {'IngredientType': BlocProvider.of<IngredientTypeBloc>(context)}.entries,
    );

    streamCheck = checkSel.stream;

    // TODO: implement initState

    widget.strm_reset_form.listen((status) {
      if (status) {
        _focusNode.unfocus();
        setState(() {
          select_index_row = -1;
        });
      }
    });

    super.initState();
  }

  void setCheckSelect() {
    if (widget.blocSelect == 'Ingredient') {
      List<Ingredient> lst = widget.data as List<Ingredient>;
      lst.forEach((element) {
        setState(() {
          checkSelect.addEntries({'${element.id}': false}.entries);
        });
      });
    }
  }

  void addCheckSelect(String key) {
    checkSelect.addEntries({key: false}.entries);
  }

  @override
  Widget build(BuildContext context) {
    _nodeAttachment.reparent();
    setCheckSelect();
    return Expanded(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //  menuBarCenter(),
            ],
          ),
          Container(
            padding: EdgeInsets.only(left: 0, right: 0, top: 0),
            width: double.maxFinite,
            height: MediaQuery.of(context).size.height - 188,
            color: const Color.fromARGB(255, 39, 39, 39),
            child: GestureDetector(
              child: MouseRegion(
                onEnter: (event) {
                  _focusNode.requestFocus();
                },
                onExit: (event) {
                  _focusNode.unfocus();
                },
                child: Row(
                  children: [
                    menuBarCenter(
                      checkStream: streamCheck,
                      deletes: widget.deletes,
                    ),




                    Expanded(

                      child: BlocConsumer<B, S>(
                        builder: widget.builder, 
                        listener: widget.listener),


                  /*    child: BlocConsumer<IngredientBloc, IngredientState>(
                        listener: (context, state) {
                          if (state is IngredientLoad) {
                            setState(() {
                              widget.data = state.lst;
                            });
                          }
                          if (state is IngredientResetFormState) {
                            setState(() {
                              select_index_row = -1;
                              _focusNode.unfocus();
                            });
                          }
                        },
                      
                        builder: (context, state) {
                          return DataTable2(
                            // showHeadingCheckBox: true,
                            //  showCheckboxColumn: true,
                            isHorizontalScrollBarVisible: true,
                            isVerticalScrollBarVisible: true,
                            dataRowHeight: 50,

                            // isVerticalScrollBarVisible: true,
                            scrollController: widget.controller,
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
                            minWidth: widget.mapColumn.length * 200,

                            columns: widget.mapColumn.keys.toList().map((e) {
                              return DataColumn2(
                                isResizable: true,
                                label: e.toLowerCase() == '#'
                                    ? Checkbox(
                                        value: checkAll,
                                        checkColor: Colors.white,
                                        hoverColor: const Color.fromARGB(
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
                                            checkAll = value!;
                                          });

                                          if (value!) {
                                            setState(() {
                                              widget.data.forEach((element) {
                                                listCheck.add(
                                                  (element as Ingredient).id!,
                                                );
                                              });

                                              checkSel.sink.add(listCheck);
                                            });
                                          } else {
                                            setState(() {
                                              listCheck.clear();
                                              checkSel.sink.add(listCheck);
                                            });
                                          }
                                        },
                                      )
                                    : Text(e),

                                size: widget.mapColumn[e]?['size'],
                                fixedWidth:
                                    (e.toUpperCase() == 'ID' ||
                                        e.toLowerCase() == '#')
                                    ? 30
                                    : null,
                              );
                            }).toList(),

                            rows: List<DataRow>.generate(
                              widget.data.length,
                              (index) => DataRow(
                                onSelectChanged: (value) {
                                  if (_focused) {
                                    _focusNode.unfocus();
                                  } else {
                                    _focusNode.requestFocus();
                                  }
                                  setState(() {
                                    select_index_row = index;
                                    widget.loadForm(index);
                                  });
                                },
                                color: WidgetStatePropertyAll<Color>(
                                  //index % 2 == 0
                                  index == select_index_row
                                      ? Colors.blue
                                      : index % 2 == 0
                                      ? const Color.fromARGB(255, 49, 49, 49)
                                      : Themecolor.panelBorder,
                                ),

                                cells: widget.mapColumn.keys.map((element) {
                                  String dataCell =
                                      (widget.data[index] as Ingredient)
                                          .toJson()[element]
                                          .toString();

                                  String dataCellId =
                                      (widget.data[index] as Ingredient)
                                          .toJson()['id']
                                          .toString();

                                  return DataCell(
                                    element == '#'
                                        ? Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  top: 6,
                                                ),
                                                child: Checkbox(
                                                  fillColor:
                                                      WidgetStatePropertyAll<
                                                        Color
                                                      >(Themecolor.panelBorder),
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
                                                    color: const Color.fromARGB(
                                                      255,
                                                      194,
                                                      194,
                                                      194,
                                                    ),
                                                    width: 0.6,
                                                  ),
                                                  value: listCheck.contains(
                                                    (widget.data[index]
                                                            as Ingredient)
                                                        .toJson()['id'],
                                                  ),

                                                  onChanged: (value) {
                                                    setState(() {
                                                      if (value!) {
                                                        listCheck.add(
                                                          (widget.data[index]
                                                                  as Ingredient)
                                                              .toJson()['id'],
                                                        );
                                                        checkSel.sink.add(
                                                          listCheck,
                                                        );
                                                      } else {
                                                        listCheck.remove(
                                                          (widget.data[index]
                                                                  as Ingredient)
                                                              .toJson()['id'],
                                                        );
                                                      }
                                                      checkSel.sink.add(
                                                        listCheck,
                                                      );
                                                    });

                                                    checkSelect.update(
                                                      '1',
                                                      (value) => true,
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          )
                                        : GestureDetector(
                                            onTap: () {
                                              widget.loadForm(index);
                                              setState(() {
                                                select_index_row = index;
                                              });
                                            },
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                    4,
                                                  ),
                                                  child: Text(
                                                    dataCell,
                                                    style:
                                                        select_index_row ==
                                                            index
                                                        ? fontSys
                                                              .itemTabSelectRow
                                                        : fontSys.itemTab,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                  );
                                }).toList(),
                              ),
                            ),
                          );



                          
                        },
                      ),
*/







                    ),
                  ],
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
                        color: const Color.fromARGB(255, 75, 75, 75),
                        width: 0.9,
                      ),
                    ),
                  ),
                  // width: 200,
                  height: 30,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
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
    );
  }

  void _handleFocusChange() {
    if (_focusNode.hasFocus != _focused) {
      setState(() {
        _focused = _focusNode.hasFocus;
      });
    }
  }

  KeyEventResult _handleKeyPress(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent) {
      print('key down');
      debugPrint(
        'Focus node ${node.debugLabel} got key event: ${event.logicalKey}',
      );
      switch (event.logicalKey) {
        case LogicalKeyboardKey.arrowDown:
          debugPrint('Changing color to red.');
          setState(() {
            if (select_index_row < widget.data.length - 1) {
              select_index_row++;
              widget.loadForm(select_index_row);
              /*   if (!BlocProvider.of<IngredientTypeBloc>(
                context,
              ).getDirtyFields.containsValue(true)) {
                
                setFormField(select_index_row);
              }*/
            }
          });
          return KeyEventResult.handled;
        case LogicalKeyboardKey.arrowUp:
          debugPrint('Changing color to green.');
          setState(() {
            if (select_index_row > 0) {
              select_index_row--;
              widget.loadForm(select_index_row);

              /*if (!BlocProvider.of<IngredientTypeBloc>(
                context,
              ).getDirtyFields.containsValue(true)) {
                select_index_row--;
                setFormField(select_index_row);
              }*/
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

  void setFormField(int index) {}
}
