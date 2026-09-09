import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:np2026fe/bloc/ingredient_bloc.dart';
import 'package:np2026fe/bloc/ingredient_type_bloc.dart';
import 'package:np2026fe/bloc/menu_principal_bloc.dart';
import 'package:np2026fe/bloc/tabs_bloc.dart';
import 'package:np2026fe/repositories/ingredients_repository/IngredientRepository.dart';
import 'package:np2026fe/repositories/ingredients_repository/typeRepository.dart';
import 'package:np2026fe/screens/entry.dart';
import 'package:np2026fe/services/IngredientService.dart';
import 'package:pine/di/dependency_injector_helper.dart';
import 'package:provider/provider.dart';
import 'package:window_manager/window_manager.dart';
import 'package:flutter_hotkeys/flutter_hotkeys.dart';





void main(List<String> args) async{
   WidgetsFlutterBinding.ensureInitialized();

   await windowManager.ensureInitialized();
  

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
  });

//shortcuts del sistema
Hotkeys.register('ctrl+s', () {
  
});
  

   runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context)  => DependencyInjectorHelper(
          blocs: [
            BlocProvider<IngredientTypeBloc>(create: (context) => IngredientTypeBloc(typeRepo: context.read()),),
            BlocProvider<TabsBloc>(create: (context) => TabsBloc(),),
            BlocProvider<MenuPrincipalBloc>(create: (context) => MenuPrincipalBloc(),),
            BlocProvider<IngredientBloc>(create: (context) => IngredientBloc(typeRepo: context.read(), ingredientRepo: context.read(),))          
          ],
          mappers: [],
          providers: [
            Provider<IngredientService>(create: (context) => IngredientService(dio: Dio())),
          ],
          repositories: [
            RepositoryProvider<TypeRepository>(create: (context) => TypeRepository(),),
            RepositoryProvider<IngredientRepository>(create: (context) => IngredientRepository(ingredientService: context.read()),)           
          ],
  

    child: MaterialApp(
      title: 'NP 2026',
      debugShowCheckedModeBanner: false,         
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: const Color(0xFF181818),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF181818),
          foregroundColor: Color(0xFFE8E8E8),
          elevation: 0,
        ),
      ),
      home: const EntryPoint(),)
    );

  }




