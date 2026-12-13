import 'package:flutter/material.dart';
import 'package:np2026fe/screens/entry.dart';

class ProductTypesTablePortlet extends StatefulWidget {
  const ProductTypesTablePortlet({super.key});

  @override
  State<ProductTypesTablePortlet> createState() => _ProductTypesTablePortletState();
}

class _ProductTypesTablePortletState extends State<ProductTypesTablePortlet> {
  String _filter = '';

  final List<Map<String, String>> _productTypes = [
    {
      'id': 'TP-001',
      'nome': 'Materie Prime',
      'descrizione': 'Componenti base destinati alla lavorazione e produzione interna',
      'data_inserimento': '12/01/2026',
    },
    {
      'id': 'TP-002',
      'nome': 'Semilavorati',
      'descrizione': 'Prodotti in fase intermedia di assemblaggio',
      'data_inserimento': '18/02/2026',
    },
    {
      'id': 'TP-003',
      'nome': 'Prodotti Finiti',
      'descrizione': 'Articoli pronti per la vendita diretta al cliente finale',
      'data_inserimento': '05/03/2026',
    },
    {
      'id': 'TP-004',
      'nome': 'Ricambi & Accessori',
      'descrizione': 'Parti di ricambio, consumabili e dotazioni aggiuntive',
      'data_inserimento': '22/04/2026',
    },
    {
      'id': 'TP-005',
      'nome': 'Servizi / Licenze',
      'descrizione': 'Servizi di manutenzione, consulenza e licenze software',
      'data_inserimento': '10/05/2026',
    },
  ];

  /// Apre la modale per aggiungere una nuova tipologia e aggiorna la tabella
  Future<void> _onAddProductType() async {
   /* final result = await showErpRecordModal(context);
    if (result != null) {
      final now = DateTime.now();
      final today =
          '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';

      setState(() {
        _productTypes.insert(0, {
          'id': result['id'] ?? '',
          'nome': result['nome'] ?? '',
          'descrizione': result['descrizione'] ?? '',
          'data_inserimento': today,
        });
      });
    }*/
  }

  void _onDeleteProductType(Map<String, String> item) {
    setState(() {
      _productTypes.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleRows = _productTypes.where((row) {
      final q = _filter.toLowerCase();
      return (row['id'] ?? '').toLowerCase().contains(q) ||
          (row['nome'] ?? '').toLowerCase().contains(q) ||
          (row['descrizione'] ?? '').toLowerCase().contains(q);
    }).toList();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. HEADER PORTLET CON TITOLO, FILTRO E PULSANTE "+ NUOVA"
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
             //   const Icon(Icons.category_outlined, size: 17, color: AppColors.navBarBlue),
              //  const SizedBox(width: 8),
                Container(
                  width: 200,
                  child: const Text(
                    'Tipologie Prodotto',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 80),
           /*    Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.subHeaderBg,
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    '${visibleRows.length}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),*/
              
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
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
                        Image.asset(
                          'assets/images/delete.png',
                          height: 25,
                          color: Colors.black54,
                        ),
                    ],
                  ),
                ),
                const Spacer(),

                // Input filtro rapido
                SizedBox(
                  width: 210,
                  height: 28,
                  child: TextField(
                    onChanged: (v) => setState(() => _filter = v),
                    style: const TextStyle(fontSize: 12),
                    decoration: InputDecoration(
                      hintText: 'Cerca ID, nome o descrizione...',
                      hintStyle: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                      prefixIcon: const Icon(Icons.filter_list, size: 15),
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(2),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(2),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // Pulsante "+ Nuova" in stile NetSuite
                SizedBox(
                  height: 28,
                  child: ElevatedButton.icon(
                    onPressed: _onAddProductType,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.linkBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                    ),
                    icon: const Icon(Icons.add, size: 15),
                    label: const Text(
                      'Nuova Tipologia',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.border),

          // 2. TABELLA SCORREVOLE
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: constraints.maxWidth),
                      child: DataTable(
                        
                        headingRowHeight: 34,
                        dataRowMinHeight: 38,
                        dataRowMaxHeight: 38,
                        horizontalMargin: 16,
                        columnSpacing: 24,
                        dividerThickness: 0.1,
                        headingRowColor: WidgetStateProperty.all(AppColors.canvasBg),
                        columns: const [
                          DataColumn(label: _ErpColHeader('ID')),
                          DataColumn(label: _ErpColHeader('NOME')),
                          DataColumn(label: _ErpColHeader('DESCRIZIONE')),
                          DataColumn(label: _ErpColHeader('DATA INSERIMENTO')),
                          DataColumn(label: _ErpColHeader('AZIONI')),
                        ],
                        rows: visibleRows.map((row) {
                          return DataRow(

                            cells: [
                              // Colonna ID (blu cliccabile stile NetSuite)
                              DataCell(
                                Text(
                                  row['id'] ?? '',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.linkBlue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              // Colonna Nome
                              DataCell(
                                Text(
                                  row['nome'] ?? '',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),

                              // Colonna Descrizione
                              DataCell(
                                ConstrainedBox(
                                  constraints: const BoxConstraints(maxWidth: 380),
                                  child: Text(
                                    row['descrizione'] ?? '',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ),
                              ),

                              // Colonna Data Inserimento
                              DataCell(
                                Text(
                                  row['data_inserimento'] ?? '',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),

                              // Colonna Azioni rapide
DataCell(
Row(
mainAxisSize: MainAxisSize.min,
children: [
InkWell(
onTap: () => _onDeleteProductType(row),
child: const Tooltip(
message: 'Elimina',
child: Icon(
Icons.delete_outline,
size: 16,
color: AppColors.kpiRed,
),
),
),
],
),
),
],
);
}).toList(),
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
