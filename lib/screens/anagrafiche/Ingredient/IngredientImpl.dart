import 'package:currency_textfield/extensions.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:dropdown_flutter/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/ingredient_bloc.dart';
import 'package:np2026fe/bloc/ingredient_type_bloc.dart';
import 'package:np2026fe/models/ingredients/Ingredient.dart';
import 'package:np2026fe/models/ingredients/IngredientType.dart';
import 'package:np2026fe/repositories/ingredients_repository/IngredientRepository.dart';
import 'package:np2026fe/repositories/ingredients_repository/typeRepository.dart';
import 'package:np2026fe/utilities/ThemeColor.dart';
import 'package:np2026fe/utilities/font_box/fontsSys.dart';
import 'package:np2026fe/utilities/txtFieldStyle/textFieldStyleResource.dart';
import 'package:np2026fe/widgets/buttons/buttonForm.dart';
import 'package:np2026fe/widgets/dataTable/DataTableWidget.dart';
import 'package:np2026fe/widgets/dataTableWidgets/intensionDataTable.dart';
import 'package:currency_textfield/currency_textfield.dart';
import 'package:np2026fe/screens/anagrafiche/interfaces/storedInterface.dart';
import 'package:rxdart/subjects.dart';

class IngredientImpl extends StatefulWidget with Storedinterface<Ingredient>{
  const IngredientImpl({super.key});

  @override
  State<IngredientImpl> createState() => _IngredientImplState();
  
  @override
  Ingredient delete(T) {
    // TODO: implement delete
    throw UnimplementedError();
  }
  
  @override
  void filter(Map<String, dynamic> filter) {
    // TODO: implement filter
  }
  
 
  
  @override
  Ingredient save(T) {
    // TODO: implement save
    throw UnimplementedError();
  }
  
  @override
  Ingredient update(T) {
    // TODO: implement update
    throw UnimplementedError();
  }
  
  @override
  int deletes(List<int> ids, BuildContext context) {
    ids.forEach((id) {
        context.read<IngredientBloc>().add(removeIngredientById(id: id));
    },);
   return 0;
  }
  
  @override
  List<Ingredient> getAll() {
   return [];
  }
  
 
  
 
}

class _IngredientImplState extends State<IngredientImpl> {
  TextEditingController idController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  SingleSelectController typeController = SingleSelectController('tipologia');
  CurrencyTextFieldController priceController = CurrencyTextFieldController(
    currencySymbol: "€",
    decimalSymbol: ".",
    thousandSymbol: ",",
    currencyOnLeft: false,
    showZeroValue: true,
    maxValue: 1000,

    //initDoubleValue: 0.00,
  );

  CurrencyTextFieldController costController = CurrencyTextFieldController(
    currencySymbol: "€",
    decimalSymbol: ".",
    thousandSymbol: ",",
    currencyOnLeft: false,
    showZeroValue: true,
    maxValue: 1000,
  );
  FocusNode fn_price = FocusNode();
  FocusNode fn_cost = FocusNode();
  List<String> typeLoad = ["tipologia"];
  List<IngredientType> typeLoadObj = [];
  String typeValue = '';
  bool allCheck = false;
  late FocusNode _focusNode = FocusNode();
  late FocusAttachment _nodeAttachment;
  bool _focused = false;
  int select_index_row = -1;
  ScrollController controller = ScrollController();
  List<int> lstCheck = [];
  List<Ingredient> data = [];
  List<Ingredient> data_init = [];
  Map<String, Map<String, dynamic>> tabParameter = {}; 
  BehaviorSubject<bool> _reset_bh = BehaviorSubject<bool>.seeded(false);
  late Stream<bool> strm_reset_form;

  bool checkAll = false;
  List<int> listCheck = [];
  late BehaviorSubject<List<int>> checkSel = BehaviorSubject<List<int>>.seeded(
    [],
  );

  Map<String, bool> checkSelect = {};


   List<Ingredient> findAll() {
      return data;
   }


  @override
  void initState() {

   strm_reset_form = _reset_bh.stream;

    // TODO: implement initState
    context.read<IngredientTypeBloc>().add(IngredientTypeLoad());
    context.read<IngredientBloc>().add(findAllIngredient());
    //typeValue = typeLoad.first;
    priceController.text = '0.00';
    

    //tab parameter
    Map<String, dynamic> addId = {
      'fixedWidth':30,
      'label': 'Id',
      'size': ColumnSize.S
    };
     tabParameter.addEntries({'#': {
      'fixedWidth':30.0,
      'label': '#',
      'size': ColumnSize.S
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
    
    tabParameter.addEntries({'id': {
      'fixedWidth':30.0,
      'label': 'Id',
      'size': ColumnSize.S
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
    tabParameter.addEntries({'name': {
      'fixedWidth':0.0,
      'label': 'nome',
      'size': ColumnSize.L
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
    tabParameter.addEntries({'description': {
      'fixedWidth':0.0,
      'label': 'descrizione',
      'size': ColumnSize.L
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
     tabParameter.addEntries({'notes': {
      'fixedWidth':0.0,
      'label': 'note',
      'size': ColumnSize.L
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
     tabParameter.addEntries({'price': {
      'fixedWidth':0.0,
      'label': 'prezzo',
      'size': ColumnSize.L
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
     tabParameter.addEntries({'cost': {
      'fixedWidth':0.0,
      'label': 'costo',
      'size': ColumnSize.L
    }}.entries as Iterable<MapEntry<String, Map<String, dynamic>>>);
    


    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(color: Colors.transparent),
        child: BlocListener<IngredientTypeBloc, IngredientTypeState>(
          listener: (context, state) {
            if (state is IngredientTypeLoadState) {
              setState(() {
                //  typeLoad.clear();
                for (var element in state.data) {
                  typeLoadObj.add(element);
                  typeLoad.add(element.name);
                }
              });
            }

            // TODO: implement listener
          },

          child: Column(
            children: [
              intensionDataTable(title: 'Ingredienti'),
              Row(
                children: [
                  Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border(
                            right: BorderSide(
                              color: const Color.fromARGB(255, 63, 63, 63),
                              width: 2,
                            ),
                          ),
                        ),
                        width: 400,
                        height: MediaQuery.of(context).size.height - 212,
                        padding: EdgeInsets.all(0),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.only(
                                        left: 12,
                                        right: 12,
                                      ),
                                      color: Themecolor
                                          .containerBackgroundForField,
                                      child: TextField(
                                        style: fontSys.fildsForm,
                                        controller: idController,
                                        autofocus: true,
                                        enabled: false,
                                        decoration: txtfr.txtf_form(
                                          'ID',
                                          'valore autogenerato',
                                          AsyncSnapshot.nothing(),
                                          () => {},
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  StreamBuilder(
                                    stream: context
                                        .read<IngredientBloc>()
                                        .name_stream,
                                    builder: (context, asyncSnapshot) {
                                      return Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(
                                            left: 12,
                                            right: 12,
                                          ),

                                          child: TextField(
                                            onChanged: (value) {
                                              context
                                                  .read<IngredientBloc>()
                                                  .add(
                                                    UpdateNameIngredientEvent(
                                                      name: value,
                                                    ),
                                                  );
                                            },
                                            style: fontSys.fildsForm,
                                            cursorColor: Colors.white,
                                            cursorErrorColor: Colors.white,

                                            controller: nameController,
                                            decoration: txtfr.txtf_form(
                                              'nome',
                                              'valore obbligatorio',
                                              asyncSnapshot,
                                              () => {},
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  StreamBuilder(
                                    stream: context
                                        .read<IngredientBloc>()
                                        .description_stream,
                                    builder: (context, asyncSnapshot) {
                                      return Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(
                                            left: 12,
                                            right: 12,
                                          ),

                                          color: Themecolor
                                              .containerBackgroundForField,

                                          child: TextField(
                                            style: fontSys.fildsForm,
                                            cursorColor: Colors.white,
                                            cursorErrorColor: Colors.white,
                                            maxLines: 4,
                                            controller: descriptionController,
                                            decoration: txtfr.txtf_form(
                                              'descrizione',
                                              'valore facoltativo',
                                              asyncSnapshot,
                                              () => {},
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  StreamBuilder(
                                    stream: context
                                        .read<IngredientBloc>()
                                        .price_stream,
                                    builder: (context, asyncSnapshot) {
                                      return Container(
                                        //  padding: EdgeInsets.only(left: 12),
                                        child: Expanded(
                                          child: KeyboardListener(
                                            focusNode: fn_price,
                                            onKeyEvent: (k) {
                                              if (k.physicalKey.usbHidUsage ==
                                                  0x0007002a) {
                                                priceController.text = "";
                                              }
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 12,
                                              ),
                                              child: TextField(
                                                onChanged: (value) {
                                                  context.read<IngredientBloc>().add(
                                                    UpdatePriceIngredientEvent(
                                                      price: double.parse(
                                                        priceController
                                                            .doubleTextWithoutCurrencySymbol,
                                                      ),
                                                    ),
                                                  );
                                                },
                                                keyboardType:
                                                    TextInputType.number,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter
                                                      .digitsOnly,
                                                ],

                                                // onChanged: (value) {},
                                                style: fontSys.fildsForm,
                                                cursorColor: Colors.white,
                                                cursorErrorColor: Colors.white,
                                                controller: priceController,
                                                decoration: txtfr.txtf_form(
                                                  'prezzo',
                                                  'valore obbligatorio',
                                                  asyncSnapshot,
                                                  () => {
                                                    priceController.text = '',
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  SizedBox(width: 25),

                                  StreamBuilder(
                                    stream: context
                                        .read<IngredientBloc>()
                                        .cost_stream,
                                    builder: (context, asyncSnapshot) {
                                      return Expanded(
                                        child: KeyboardListener(
                                          focusNode: fn_cost,
                                          onKeyEvent: (k) {
                                            if (k.physicalKey.usbHidUsage ==
                                                0x0007002a) {
                                              costController.text = "";
                                            }
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              right: 12,
                                            ),
                                            child: TextField(
                                              keyboardType:
                                                  TextInputType.number,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly,
                                              ],
                                              style: fontSys.fildsForm,
                                              cursorColor: Colors.white,
                                              cursorErrorColor: Colors.white,
                                              controller: costController,
                                              decoration: txtfr.txtf_form(
                                                'costo',
                                                'valore facoltativo',
                                                asyncSnapshot,
                                                () => {
                                                  costController.text = '',
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  StreamBuilder(
                                    stream: context
                                        .read<IngredientBloc>()
                                        .notes_stream,
                                    builder: (context, asyncSnapshot) {
                                      return Expanded(
                                        child: Container(
                                          padding: EdgeInsets.only(
                                            left: 12,
                                            right: 12,
                                          ),
                                          color: Themecolor
                                              .containerBackgroundForField,
                                          child: TextField(
                                            style: fontSys.fildsForm,
                                            cursorColor: Colors.white,
                                            cursorErrorColor: Colors.white,
                                            maxLines: 4,
                                            controller: noteController,
                                            decoration: txtfr.txtf_form(
                                              'note',
                                              'valore facoltativo',
                                              asyncSnapshot,
                                              () => {},
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),

                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 10,
                                  left: 0,
                                  right: 0,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: DropdownFlutter(
                                        controller: typeController,
                                        //  hintText: 'valore obbligatorio',
                                      //  initialItem: 'tipologia',

                                        disabledDecoration:
                                            CustomDropdownDisabledDecoration(
                                              hintStyle: fontSys.fildsForm,
                                            ),

                                        decoration: CustomDropdownDecoration(
                                          hintStyle: fontSys.fildsFormDisabled,
                                          listItemStyle: fontSys.fildsForm,
                                          headerStyle: fontSys.fildsForm,
                                          closedFillColor: Themecolor.border,
                                          expandedFillColor:
                                              const Color.fromARGB(
                                                255,
                                                49,
                                                49,
                                                49,
                                              ),

                                          // prefixIcon: Icon(Icons.type_specimen),
                                          expandedBorder: Border.all(
                                            color: Themecolor.containerBorder,
                                            width: 0.5,
                                          ),
                                          closedBorder: Border.all(
                                            color: Themecolor.containerBorder,
                                            width: 0.5,
                                          ),
                                        ),
                                        items: typeLoad.map<String>((e) {
                                          return e;
                                        }).toList(),
                                        onChanged: (value) {
                                          setState(() {
                                            typeController.value = value!;
                                            context.read<IngredientBloc>().add(
                                              UpodateTypeIngredientEvent(
                                                type: typeController.value,
                                              ),
                                            );
                                            //typeValue = value!.value;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 20),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Divider(
                                            color: Colors.blue, // Line color
                                            thickness:
                                                0.5, // Line height/weight
                                            indent:
                                                12, // Empty space before the line
                                            endIndent: 12,
                                            height:
                                                0.1, // Empty space after the line
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          typeValue != 'tipologia'
                                              ? 'valore obbligatorio'
                                              : 'valore richiesto',
                                          style: TextStyle(
                                            color: typeValue != 'tipologia'
                                                ? Colors.blue
                                                : Colors.red,
                                            fontSize: 12,
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border(
                            right: BorderSide(
                              color: const Color.fromARGB(255, 63, 63, 63),
                              width: 0,
                            ),
                          ),
                        ),
                        width: 400,
                        height: 57,
                        //  padding: EdgeInsets.only(top: 7),
                        child: Row(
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
                                    evt: () {
                                      resetForm();
                                    },
                                    label: 'Resetta',
                                    data: true,
                                    dirty: {},
                                  ),
                                  SizedBox(width: 15),

                                  StreamBuilder(
                                    stream: context
                                        .read<IngredientBloc>()
                                        .validate_stream,
                                    builder: (context, validate) {
                                      return buttonForm(
                                        evt: salva,
                                        label: 'Salva',
                                        data: validate.hasData,
                                        control: idController,
                                        dirty: {},
                                      );
                                    },
                                  ),
                                  SizedBox(width: 15),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  BlocListener<IngredientBloc, IngredientState>(
                    listener: (context, state) {
                      // TODO: implement listener
                      if(state is IngredientLoad) {
                        print('satato ingredient arrivato');
                        setState(() {
                          data.clear();
                          data.addAll(state.lst);
                        });
                      }
                    },
                    child: DataTableWidget(
                      focusNode: _focusNode,
                      controller: controller,
                      data: data,
                      blocSelect: 'Ingredient',
                      setFormField: setFormField,
                      alertDirtyForm: alertDirtyForm,
                      prt: prt,
                      resetDirtyFields: resetDirtyFields,
                      salva: salva,
                      idController: idController,
                      mapColumn: tabParameter,
                      deletes: widget.deletes,
                      loadForm: loadForm,   
                      strm_reset_form: strm_reset_form,   
                      bloc: BlocProvider(create: (context) => IngredientBloc(typeRepo: context.read<TypeRepository>(), ingredientRepo: context.read<IngredientRepository>()),),
                      listener: (context, state) {
                          if (state is IngredientLoad) {
                            setState(() {
                              data = state.lst;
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
                           minWidth: tabParameter.length * 200,

                            columns: tabParameter.keys.toList().map((e) {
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
                                              data.forEach((element) {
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

                                size: tabParameter[e]?['size'],
                                fixedWidth:
                                    (e.toUpperCase() == 'ID' ||
                                        e.toLowerCase() == '#')
                                    ? 30
                                    : null,
                              );
                            }).toList(),

                            rows: List<DataRow>.generate(
                              data.length,
                              (index) => DataRow(
                                onSelectChanged: (value) {
                                  if (_focused) {
                                    _focusNode.unfocus();
                                  } else {
                                    _focusNode.requestFocus();
                                  }
                                  setState(() {
                                    select_index_row = index;
                                    loadForm(index);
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

                                cells: tabParameter.keys.map((element) {
                                  String dataCell =
                                      (data[index] as Ingredient)
                                          .toJson()[element]
                                          .toString();

                                  String dataCellId =
                                      (data[index] as Ingredient)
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
                                                    (data[index]
                                                            as Ingredient)
                                                        .toJson()['id'],
                                                  ),

                                                  onChanged: (value) {
                                                    setState(() {
                                                      if (value!) {
                                                        listCheck.add(
                                                          (data[index]
                                                                  as Ingredient)
                                                              .toJson()['id'],
                                                        );
                                                        checkSel.sink.add(
                                                          listCheck,
                                                        );
                                                      } else {
                                                        listCheck.remove(
                                                          (data[index]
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
                                              loadForm(index);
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
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void salva(bool status) {
    Ingredient ingredient = Ingredient(
      name: nameController.text,
      description: descriptionController.text,
      cost: costController.doubleValue,
      notes: noteController.text,
      ingredientType: typeLoadObj.firstWhere(
        (element) => element.name == typeController.value,
      ),
      price: priceController.doubleValue,
    );
    context.read<IngredientBloc>().add(
      AddNewIngredient(ingredient: ingredient),      
    );
    resetForm();
  }

  resetForm() {
     idController.text="";
     nameController.text="";
     descriptionController.text="";
     noteController.text="";
     priceController.text="0.0";
     costController.text="0.0";
     typeController.value ='tipologia';   
     _reset_bh.sink.add(true);
  }

  loadForm(int index) {
     idController.text= '${data[index].id}';
     nameController.text= data[index].name;
     descriptionController.text= data[index].description!;
     noteController.text= data[index].notes!;
     priceController.text='${data[index].price.toStringAsFixed(2)}';
     costController.text='${data[index].cost!.toStringAsFixed(2)}';
     typeController.value =data[index].ingredientType.name;   
  }

  prt() {}

  setFormField() {}

  resetDirtyFields() {}

 

  alertDirtyForm() {}
}
