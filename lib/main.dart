import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/client_bloc.dart';
import 'package:np2026fe/bloc/ingredient_bloc.dart';
import 'package:np2026fe/bloc/ingredient_type_bloc.dart';
import 'package:np2026fe/bloc/menu_principal_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/repositories/ingredients_repository/IngredientRepository.dart';
import 'package:np2026fe/repositories/ingredients_repository/typeRepository.dart';
import 'package:np2026fe/screens/entry.dart';
import 'package:np2026fe/services/ClientService.dart';
import 'package:np2026fe/services/IngredientService.dart';
import 'package:pine/di/dependency_injector_helper.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';
import 'package:flutter_hotkeys/flutter_hotkeys.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  /* await windowManager.ensureInitialized();

  WindowOptions windowOptions = WindowOptions(
    fullScreen: true,
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden,
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });*/

  //shortcuts del sistema
  Hotkeys.register('ctrl+s', () {});

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://127.0.0.1:8087/env',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) => DependencyInjectorHelper(
    blocs: [
      BlocProvider<IngredientTypeBloc>(
        create: (context) => IngredientTypeBloc(typeRepo: context.read()),
      ),
      BlocProvider<TabsBloc>(create: (context) => TabsBloc()),
      BlocProvider<MenuPrincipalBloc>(create: (context) => MenuPrincipalBloc()),
      BlocProvider<IngredientBloc>(
        create: (context) => IngredientBloc(
          typeRepo: context.read(),
          ingredientRepo: context.read(),
        ),
      ),
      BlocProvider<ClientBloc>(
        create: (context) => ClientBloc(clserv: context.read<Clientservice>()),
      ),
    ],
    mappers: [],
    providers: [
      Provider<IngredientService>(
        create: (context) => IngredientService(dio: Dio()),
      ),
      Provider<Clientservice>(create: (context) => Clientservice(dio: dio)),
    ],
    repositories: [
      RepositoryProvider<TypeRepository>(create: (context) => TypeRepository()),
      RepositoryProvider<IngredientRepository>(
        create: (context) =>
            IngredientRepository(ingredientService: context.read()),
      ),
    ],

    child: MaterialApp(
      title: 'NP 2026',
      debugShowCheckedModeBanner: false,
      themeAnimationStyle: AnimationStyle.noAnimation,
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        splashFactory: NoSplash.splashFactory,

        // 2. IMPORTANTE: Sovrascrive i tempi delle animazioni interne degli InkWell
        // Impostando gli "style" a noAnimation, i passaggi di colore diventano istantanei.
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        scaffoldBackgroundColor: const Color(0xFF181818),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF181818),
          foregroundColor: Color(0xFFE8E8E8),
          elevation: 0,
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStateProperty.all(Colors.blue),
          thickness: WidgetStateProperty.resolveWith((state) {
            if (state.contains(WidgetState.hovered)) return 3.0;
            return 2.0;
          }),
        ),

        menuTheme: MenuThemeData(
          style: MenuStyle(
            backgroundColor: WidgetStatePropertyAll<Color>(
              const Color.fromARGB(255, 56, 56, 56),
            ), // Sfondo sottomenu
            elevation: const WidgetStatePropertyAll<double>(6),
            shape: WidgetStatePropertyAll<OutlinedBorder>(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  8,
                ), // Angoli arrotondati moderni
                // side: BorderSide(color: Colors.white, width: 0.2), // Sottile bordo anti-fusione
              ),
            ),
          ),
        ),

        dataTableTheme: DataTableThemeData(
          dataRowColor: WidgetStateProperty.resolveWith<Color?>((states) {
            // Se il mouse è sopra la riga, restituisce il colore personalizzato
            if (states.contains(WidgetState.hovered)) {
              return const Color.fromARGB(255, 61, 61, 61);
            }
            // Se la riga è selezionata, restituisce un altro colore
            if (states.contains(WidgetState.selected)) {
              return const Color.fromARGB(255, 73, 73, 73);
            }
            return null; // Colore di default per le righe normali
          }),
        ),
      ),
      home: const NetSuiteStyleApp(),
    ),
  );
}
