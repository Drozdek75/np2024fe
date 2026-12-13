import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:np2026fe/act/actionsEnv.dart';
import 'package:np2026fe/screens/anagrafiche/clients/client_view.dart';
import 'package:np2026fe/screens/anagrafiche/clients/clients_modal.dart';
import 'package:np2026fe/screens/anagrafiche/tipologie/typeAllUI.dart';
import 'package:np2026fe/screens/anagrafiche/typeAll/typeP.dart';
import 'package:np2026fe/services/ClientService.dart';

typedef fnc = Future<void> Function();

Future<Map<String, String>?> showErpClientModal(
  BuildContext context, {
  Map<String, String>? initialData,
}) {
  return showDialog<Map<String, String>>(
    context: context,
    barrierDismissible: false,
    builder: (context) => ErpClientFormModal(initialData: initialData),
  );
}

class AppColors {
  static const Color canvasBg = Color(
    0xFFEDF1F5,
  ); // Sfondo pagina grigio-azzurro chiaro
  static const Color subHeaderBg = Color(
    0xFFE3E8EE,
  ); // Barra sotto-intestazione ("Home")
  static const Color navBarBlue = Color(
    0xFF4A5D75,
  ); // Barra navigazione blu ardesia
  static const Color navBarDark = Color(
    0xFF39495D,
  ); // Hover / Tab attiva nella barra blu
  static const Color cardBg = Color(0xFFFFFFFF); // Card e pannelli bianchi
  static const Color border = Color(0xFFD5DCE4); // Bordi sottili delle portlet
  static const Color linkBlue = Color(0xFF2B6CB0); // Testi cliccabili / Link
  static const Color textPrimary = Color(0xFF2D3748); // Testo scuro principale
  static const Color textSecondary = Color(
    0xFF718096,
  ); // Etichette e sottotitoli
  static const Color kpiGreen = Color(
    0xFF5A9E56,
  ); // Accento verde KPI ("$184.8K", "+751.9%")
  static const Color kpiRed = Color(0xFFD9534F); // Accento rosso Expenses
  static const Color tileYellow = Color(0xFFFDF3C7); // Sfondo icona A/R Aging
  static const Color tileGreen = Color(
    0xFFE2F3D5,
  ); // Sfondo icona Balance Sheet
  static const Color tileBlue = Color(
    0xFFDCEBFA,
  ); // Sfondo icona Budget vs Actual
}

class NetSuiteStyleApp extends StatelessWidget {
  const NetSuiteStyleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Enterprise ERP Studio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: AppColors.canvasBg,
        colorScheme: const ColorScheme.light(
          primary: AppColors.navBarBlue,
          surface: AppColors.cardBg,
        ),
      ),
      home: const MainErpLayout(),
    );
  }
}

class MainErpLayout extends StatefulWidget {
  const MainErpLayout({super.key});

  @override
  State<MainErpLayout> createState() => _MainErpLayoutState();
}

class _MainErpLayoutState extends State<MainErpLayout> {
  // Indice barra laterale destra (-1 = pannello chiuso)
  int _selectedSideIndex = 0;

  // Gestione Tab scorrevoli nel pannello centrale
  final ScrollController _tabScrollController = ScrollController();
  int _activeTabIndex = 0;
  final List<Map<String, dynamic>> _openTabs = [
    {
      'title': 'Key Performance Indicators',
      'icon': Icons.analytics_outlined,
      'type': 'kpi_table',
      'widgetLoad': EnterpriseKpiTablePortlet(),
    },
    {
      'title': 'Subsidiary Navigator',
      'icon': Icons.account_tree_outlined,
      'type': 'subsidiary',
      'widgetLoad': ProductTypesTablePortlet(),
    },
    {
      'title': 'A/R Aging Report',
      'icon': Icons.receipt_long_outlined,
      'type': 'kpi_table',
      'widgetLoad': EnterpriseKpiTablePortlet(),
    },
    {
      'title': 'Budget vs Actual',
      'icon': Icons.pie_chart_outline,
      'type': 'kpi_table',
      'widgetLoad': EnterpriseKpiTablePortlet(),
    },
  ];

  // Voci barra destra stile VS Code
  final List<Map<String, dynamic>> _rightMenuItems = [
    {'icon': Icons.speed_rounded, 'label': 'KPI & Reminders'},
    {'icon': Icons.folder_special_outlined, 'label': 'Shortcuts'},
    {'icon': Icons.bar_chart_rounded, 'label': 'New Customers'},
    {'icon': Icons.settings_outlined, 'label': 'Portlet Settings'},
  ];

  late final Map<String, dynamic> action = {
    'Clienti': () => ActionEnv.showErpClientModal(context),
    'Tipologie': () => ActionEnv.showErpRecordModal(context),
  };

  late final Map<String, dynamic> actionWidget = {
    'Clienti': ActionEnv.showErpClientModal(context),
    'Tipologie': ActionEnv.showErpRecordModal(context),
  };

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    _tabScrollController.dispose();
    super.dispose();
  }

  void _onSideIconTap(int index) {
    setState(() {
      _selectedSideIndex = (_selectedSideIndex == index) ? -1 : index;
    });
  }

  bool exsistTab(String title) {
    bool ret = false;
    ret = _openTabs.any((element) => element['title'] == title);
    return ret;
  }

  void _closeTab(int index) {
    setState(() {
      _openTabs.removeAt(index);
      if (_openTabs.isEmpty) {
        _activeTabIndex = -1;
      } else if (_activeTabIndex >= _openTabs.length) {
        _activeTabIndex = _openTabs.length - 1;
      }
    });
  }

  void _addNewTab() {
    setState(() {
      final count = _openTabs.length + 1;
      _openTabs.add({
        'title': 'Report #$count',
        'icon': Icons.description_outlined,
        'type': 'kpi_table',
        'widgetLoad': EnterpriseKpiTablePortlet(),
      });
      _activeTabIndex = _openTabs.length - 1;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_tabScrollController.hasClients) {
        _tabScrollController.animateTo(
          _tabScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _addNewTab2(String title, Widget action) {
    print(title);
    setState(() {
      final count = _openTabs.length + 1;
      _openTabs.add({
        'title': '$title',
        'icon': Icons.description_outlined,
        'type': 'kpi_table',
        'widgetLoad': action,
      });
      _activeTabIndex = _openTabs.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 1. TOP HEADER BIANCO + BARRA NAVIGAZIONE BLU ARDESIA
          _buildTopEnterpriseHeader(),

          // 2. CORPO PRINCIPALE + BARRA LATERALE DESTRA STILE VS CODE
          Expanded(
            child: Row(
              children: [
                // Pannello centrale con TabBar scorrevole
                Expanded(
                  child: Column(
                    children: [
                      _buildScrollableTabBar(),
                      Expanded(child: _buildActiveWorkspace()),
                    ],
                  ),
                ),

                // Pannello laterale espandibile destro (KPI Meter + Reminders)
                if (_selectedSideIndex != -1) _buildRightSidePanel(),

                // Activity Bar fissa all'estrema destra stile VS Code
                _buildRightActivityBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Header a due livelli ripreso fedelmente dallo screenshot
  Widget _buildTopEnterpriseHeader() {
    final navItems = [
      'Anagrafiche',
      'Sales/Marketing',
      'Expenses',
      'HR',
      'Financial',
      'Reports',
      'Analytics',
      'Documents',
      'Setup',
    ];

    final subMenu = {
      'Anagrafiche': ['Tipologie', 'Prodotti', 'Ingredienti', 'Clienti'],
    };

    return Column(
      children: [
        // Livello 1: Brand + Barra di ricerca centrale + Help/Feedback
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          color: AppColors.cardBg,
          child: Row(
            children: [
              const Text(
                'ORACLE',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  letterSpacing: 1.1,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'NETSUITE',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  letterSpacing: 0.8,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              // Input di ricerca stile NetSuite
              Container(
                width: 320,
                height: 30,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.border, width: 1.2),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.search,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.help_outline,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              const Text(
                'Help',
                style: TextStyle(fontSize: 12, color: AppColors.textPrimary),
              ),
              const SizedBox(width: 14),
              const Icon(
                Icons.feedback_outlined,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 4),
              const Text(
                'Feedback',
                style: TextStyle(fontSize: 12, color: AppColors.textPrimary),
              ),
              const SizedBox(width: 14),
              const CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.subHeaderBg,
                child: Icon(
                  Icons.person,
                  size: 15,
                  color: AppColors.navBarBlue,
                ),
              ),
            ],
          ),
        ),

        // Livello 2: Barra blu ardesia con voci menu
        Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          color: AppColors.navBarBlue,
          child: Row(
            children: [
              const Icon(Icons.history, size: 16, color: Colors.white70),
              const SizedBox(width: 10),
              const Icon(Icons.star, size: 16, color: Colors.white70),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: AppColors.navBarDark,
                child: const Icon(Icons.home, size: 16, color: Colors.white),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: navItems.map((item) {
                    return PopupMenuButton<String>(
                      tooltip: item,
                      offset: const Offset(0, 34),

                      itemBuilder: (BuildContext context) {
                        return subMenu['Anagrafiche']!.map((String e) {
                          return PopupMenuItem<String>(
                            onTap: () {
                              // actionSub['e'];
                              // action[e].call();
                              print('${exsistTab(e)} - $e');
                              if (!exsistTab(e)) {
                                if (e == 'Clienti') {
                                  _addNewTab2(e, EnterpriseKpiTablePortlet());
                                } else if (e == 'Tipologie') {
                                  _addNewTab2(e, ProductTypesTablePortlet());
                                }
                              }
                            },
                            value: e, // Passa il valore dell'elemento corrente
                            child: Text(
                              '$e', // Usa 'e' invece di 'item'
                              style: const TextStyle(fontSize: 12.5),
                            ),
                          );
                        }).toList();
                      },

                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Center(
                          child: Text(
                            item,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// TabBar scorrevole stile VS Code adattata alla palette NetSuite
  Widget _buildScrollableTabBar() {
    return Container(
      height: 36,
      decoration: const BoxDecoration(
        color: AppColors.subHeaderBg,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Listener(
              onPointerSignal: (pointerSignal) {
                if (pointerSignal is PointerScrollEvent &&
                    _tabScrollController.hasClients) {
                  final newOffset =
                      (_tabScrollController.offset +
                              pointerSignal.scrollDelta.dy)
                          .clamp(
                            0.0,
                            _tabScrollController.position.maxScrollExtent,
                          );
                  _tabScrollController.jumpTo(newOffset);
                }
              },
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.trackpad,
                  },
                ),
                child: ListView.builder(
                  controller: _tabScrollController,
                  scrollDirection: Axis.horizontal,
                  itemCount: _openTabs.length,
                  itemBuilder: (context, index) {
                    final tab = _openTabs[index];
                    final isActive = index == _activeTabIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _activeTabIndex = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.cardBg
                              : AppColors.subHeaderBg,
                          border: Border(
                            right: const BorderSide(
                              color: AppColors.border,
                              width: 1,
                            ),
                            top: BorderSide(
                              color: isActive
                                  ? AppColors.navBarBlue
                                  : Colors.transparent,
                              width: 2.5,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              tab['icon'],
                              size: 14,
                              color: isActive
                                  ? AppColors.linkBlue
                                  : AppColors.textSecondary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              tab['title'],
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isActive
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                                color: isActive
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () => _closeTab(index),
                              child: Icon(
                                Icons.close,
                                size: 13,
                                color: isActive
                                    ? AppColors.textPrimary
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: _addNewTab,
            tooltip: 'Nuova scheda',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            icon: const Icon(Icons.add, size: 17, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  /// Area principale con Portlet "Tiles" + Portlet "Key Performance Indicators" (Tabella)
  Widget _buildActiveWorkspace() {
    if (_openTabs.isEmpty || _activeTabIndex == -1) {
      return Center(
        child: ElevatedButton.icon(
          onPressed: _addNewTab,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.navBarBlue,
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.add, size: 16),
          label: const Text('Apri Portlet'),
        ),
      );
    } else if (!_openTabs.isEmpty && _activeTabIndex != -1) {
      Widget wd = _openTabs[_activeTabIndex]['widgetLoad'];
      return Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Sezione superiore: Portlet "Tiles" identica allo screenshot
            //_buildTilesPortlet(),
            const SizedBox(height: 14),
            // Sezione principale: Portlet con Tabella KPI
            Expanded(child: wd),
          ],
        ),
      );
    } else {
      return Text('');
    }
  }

  /// Portlet "Tiles" (A/R Aging, Balance Sheet, Budget vs Actual, Income Statement)
  Widget _buildTilesPortlet() {
    final tiles = [
      {
        'title': 'A/R Aging',
        'icon': Icons.person_search,
        'bg': AppColors.tileYellow,
        'iconColor': Colors.teal,
      },
      {
        'title': 'Balance Sheet',
        'icon': Icons.calculate,
        'bg': AppColors.tileGreen,
        'iconColor': AppColors.kpiGreen,
      },
      {
        'title': 'Budget vs Actual',
        'icon': Icons.description,
        'bg': AppColors.tileBlue,
        'iconColor': AppColors.linkBlue,
      },
      {
        'title': 'Income Statement',
        'icon': Icons.receipt_long,
        'bg': AppColors.tileBlue,
        'iconColor': AppColors.navBarBlue,
      },
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tiles',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: tiles.map((tile) {
                return Container(
                  width: 195,
                  height: 54,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: AppColors.canvasBg,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 52,
                        height: double.infinity,
                        color: tile['bg'] as Color,
                        child: Icon(
                          tile['icon'] as IconData,
                          color: tile['iconColor'] as Color,
                          size: 24,
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            tile['title'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// Pannello laterale destro stile VS Code con i widget "Reminders" e "KPI Meter" dello screenshot
  Widget _buildRightSidePanel() {
    final currentTab = _rightMenuItems[_selectedSideIndex];
    return Container(
      width: 300,
      decoration: const BoxDecoration(
        color: AppColors.canvasBg,
        border: Border(
          left: BorderSide(color: AppColors.border, width: 1),
          right: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: Column(
        children: [
          // Barra titolo pannello
          Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            color: AppColors.subHeaderBg,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  currentTab['label'].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => _selectedSideIndex = -1),
                  child: const Icon(
                    Icons.close,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                // Portlet 1: Reminders ("4 Expense Reports to Approve")
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.cardBg,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Reminders',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.only(left: 10),
                        decoration: const BoxDecoration(
                          border: Border(
                            left: BorderSide(
                              color: AppColors.linkBlue,
                              width: 3,
                            ),
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '4',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              'Expense Reports to Approve',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.linkBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Barra verticale icone a destra stile VS Code (Activity Bar)
  Widget _buildRightActivityBar() {
    return Container(
      width: 44,
      color: AppColors.navBarBlue,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: List.generate(_rightMenuItems.length, (index) {
          final isSelected = _selectedSideIndex == index;
          final item = _rightMenuItems[index];
          if (index == _rightMenuItems.length - 1) {
            return Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: _buildActivityIcon(
                  item['icon'],
                  item['label'],
                  isSelected,
                  () => _onSideIconTap(index),
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _buildActivityIcon(
              item['icon'],
              item['label'],
              isSelected,
              () => _onSideIconTap(index),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildActivityIcon(
    IconData icon,
    String tooltip,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.navBarDark : Colors.transparent,
            border: Border(
              right: BorderSide(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Icon(
            icon,
            size: 20,
            color: isSelected ? Colors.white : Colors.white70,
          ),
        ),
      ),
    );
  }
}

/// WIDGET TABELLA CENTRALE: "Key Performance Indicators" identica allo screenshot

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
