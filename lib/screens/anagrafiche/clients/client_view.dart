import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/client_bloc.dart';
import 'package:np2026fe/screens/entry.dart';

class EnterpriseKpiTablePortlet extends StatefulWidget {
  const EnterpriseKpiTablePortlet({super.key});
  @override
  State createState() => _EnterpriseKpiTablePortletState();
}

class _EnterpriseKpiTablePortletState extends State {
  String _filter = '';
  final columns = [
    'ID',
    'NOME',
    'COGNOME',
    'ALIAS',
    'EMAIL',
    'INDIRIZZO',
    'CF',
    'PIVA',
    'NOTE',
    'NOME CAMPANELLO',
    'SCALA/PIANO',
    'LOGISTICA',
    'ALLERGIE',
    'DESCRIZIONE',
  ];

  final ScrollController _verticalScrollController = ScrollController();
  final ScrollController _horizontalScrollController = ScrollController();

  final List<Map<String, dynamic>> _kpiRows = [
    {
      'id': '1',
      'firstName': 'William',
      'lastName': 'Drozdek',
      'shortName': 'WD',
      'email': 'syseng75@gmail.com',
      'address': 'Via Verdi 54 Albignasego PD',
      'cf': '',
      'piva': '',
      'note': '',
      'dorbellName': 'William Drozdek',
      'staircaseAndFloor': '3',
      'logisticNote': '',
      'allerg': '',
      'internalNote': '',
    },
  ];

  @override
  void dispose() {
    // TODO: implement dispose
    _verticalScrollController.dispose();
    _horizontalScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleRows = _kpiRows
        .where(
          (r) => r['shortName'].toLowerCase().contains(_filter.toLowerCase()),
        )
        .toList();
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Header Portlet
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 200,
                  child: const Text(
                    'Gestione account clienti',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                   
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final actions = [
                          _ToolbarAction(
                            asset: 'assets/images/backup.png',
                            label: 'backup',
                            onTap: () {},
                          ),
                          _ToolbarAction(
                            asset: 'assets/images/dbupload.png',
                            label: 'dpupload',
                            onTap: () {},
                          ),
                          _ToolbarAction(
                            label: 'export',
                            asset: 'assets/images/export.png',
                            onTap: () {},
                          ),
                          _ToolbarAction(
                            asset: 'assets/images/print.png',
                            label: 'print',
                            onTap: () {},
                          ),
                          _ToolbarAction(
                            label: 'redo',
                            asset: 'assets/images/redo.png',
                            onTap: () {},
                          ),
                          _ToolbarAction(
                            label: 'undo',
                            asset: 'assets/images/undo.png',
                            onTap: () {},
                          ),
                          _ToolbarAction(
                            label: 'delete',
                            asset: 'assets/images/delete.png',
                            onTap: () {},
                          ),
                        ];
                    
                        const double initialPadding = 80.0;
                        const double iconSize = 30.0;
                        const double spacing = 20.0;
                        const double itemWith = iconSize + spacing;
                        const kebabWith = 40.0;
                    
                        double avvailableWith =
                            constraints.maxWidth - initialPadding;
                        int visibleCount = (avvailableWith / itemWith).floor();
                    
                        if (visibleCount < actions.length) {
                          visibleCount = ((avvailableWith - kebabWith) / itemWith)
                              .floor();
                        }
                        visibleCount = visibleCount.clamp(0, actions.length);
                    
                        final visibleActions = actions
                            .take(visibleCount)
                            .toList();
                        final overflowActions = actions
                            .skip(visibleCount)
                            .toList();
                    
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const SizedBox(width: initialPadding),
                    
                    
                            for(final act in visibleActions) ...[
                               Image.asset(act.asset),
                    
                               const SizedBox(width: spacing,),
                               
                            ],
                            if (overflowActions.isNotEmpty)
            PopupMenuButton<_ToolbarAction>(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.more_vert, color: Colors.black54),
              onSelected: (action) => action.onTap(),
              itemBuilder: (context) => overflowActions.map((action) {
                return PopupMenuItem<_ToolbarAction>(
                  value: action,
                  child: Row(
                    children: [
                      Image.asset(
                        action.asset,
                        height: 20,
                        width: 20,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 12),
                      Text(action.label),
                    ],
                  ),
                );
              }).toList(),
            ),
                            ],
                    
                            );
                      },
                    ),
                  ),

                  /* child: Row(
                    children: [
                      SizedBox(width: 80),

                      GestureDetector(
                        onTap: () {
                          //showErpRecordModal(context);
                        },
                        child: Image.asset(
                          'assets/images/backup.png',
                          height: 25,
                          color: Colors.black54,
                        ),
                      ),
                      SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          showErpClientModal(context);
                        },
                        child: Image.asset(
                          'assets/images/dbupload.png',
                          height: 25,
                          color: Colors.black54,
                        ),
                      ),
                      SizedBox(width: 20),
                      Image.asset(
                        'assets/images/export.png',
                        height: 25,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 20),
                      Image.asset(
                        'assets/images/print.png',
                        height: 25,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 20),
                      Image.asset(
                        'assets/images/redo.png',
                        height: 25,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 20),
                      Image.asset(
                        'assets/images/undo.png',
                        height: 25,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          BlocProvider.of<ClientBloc>(
                            context,
                          ).add(GetClientListEvent());
                        },
                        child: Image.asset(
                          'assets/images/delete.png',
                          height: 25,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),*/
                ),
              //  const Spacer(),
                Row(
                  children: [
                    SizedBox(
                      width: 190,
                      height: 28,
                      child: TextField(
                        onChanged: (v) => setState(() => _filter = v),
                        style: const TextStyle(fontSize: 12),
                        decoration: InputDecoration(
                          hintText: 'Filter indicator...',
                          hintStyle: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.textSecondary,
                          ),
                          prefixIcon: const Icon(Icons.filter_list, size: 15),
                          contentPadding: EdgeInsets.zero,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(2),
                            borderSide: const BorderSide(
                              color: AppColors.border,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 7),
                    SizedBox(
                      height: 28,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.linkBlue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        icon: const Icon(Icons.add, size: 15),
                        label: const Text(
                          'Nuova Tipologia',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.border),
          // Tabella scorrevole stile NetSuite
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Scrollbar(
                  controller: _horizontalScrollController,
                  thumbVisibility: true,
                  trackVisibility: true,
                  notificationPredicate: (notification) =>
                      notification.depth == 1,
                  child: Scrollbar(
                    controller: _verticalScrollController,
                    thumbVisibility: true,
                    trackVisibility: true,
                    notificationPredicate: (notification) =>
                        notification.depth == 0,
                    child: SingleChildScrollView(
                      controller: _verticalScrollController,
                      scrollDirection: Axis.vertical,
                      primary: false,
                      child: SingleChildScrollView(
                        controller: _horizontalScrollController,
                        scrollDirection: Axis.horizontal,
                        primary: false,
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minWidth: constraints.maxWidth,
                          ),
                          child: DataTable(
                            showCheckboxColumn: false,
                            headingRowHeight: 34,
                            dataRowMinHeight: 36,
                            dataRowMaxHeight: 36,
                            horizontalMargin: 16,
                            columnSpacing: 24,
                            dividerThickness: 0.1,
                            headingRowColor: WidgetStateProperty.all(
                              AppColors.canvasBg,
                            ),
                            /*   columns: const [
                              DataColumn(label: _ErpColHeader('INDICATOR')),
                              DataColumn(label: _ErpColHeader('PERIOD')),
                              DataColumn(
                                label: _ErpColHeader('CURRENT'),
                                numeric: true,
                              ),
                              DataColumn(
                                label: _ErpColHeader('PREVIOUS'),
                                numeric: true,
                              ),
                              DataColumn(
                                label: _ErpColHeader('CHANGE'),
                                numeric: true,
                              ),
                            ],*/

                            columns: columns.map((e) {
                              return DataColumn(
                                label: _ErpColHeader(e),
                                numeric: e == 'CURRENT' || e == 'CHANGE'
                                    ? true
                                    : false,
                              );
                            }).toList(),

                            rows: visibleRows.map((row) {
                              final bool? isPos = row['positive'];
                              final Color changeColor = isPos == null
                                  ? AppColors.textSecondary
                                  : (isPos
                                        ? AppColors.kpiGreen
                                        : AppColors.kpiRed);
                              return DataRow(
                                onSelectChanged: (selected) {},
                                color: WidgetStateProperty.resolveWith<Color?>((
                                  Set<WidgetState> states,
                                ) {
                                  if (states.contains(WidgetState.hovered)) {
                                    return const Color.fromARGB(
                                      255,
                                      208,
                                      200,
                                      248,
                                    ).withValues(alpha: 0.12);
                                  }
                                  return null; // Uses default row color
                                }),

                                cells: [
                                  DataCell(
                                    Text(
                                      row['id'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['firstName'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.linkBlue,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['lastName'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.linkBlue,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['shortName'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.linkBlue,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['email'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.linkBlue,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['address'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['cf'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['piva'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['note'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['dorbellName'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['staircaseAndFloor'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['logisticNote'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['allerg'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                  DataCell(
                                    Text(
                                      row['internalNote'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: changeColor,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ErpColHeader extends StatelessWidget {
  final String label;
  const _ErpColHeader(this.label);
  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        color: AppColors.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }
}

class _ToolbarAction {
  final String label;
  final String asset;
  final VoidCallback onTap;

  _ToolbarAction({
    required this.label,
    required this.asset,
    required this.onTap,
  });
}
