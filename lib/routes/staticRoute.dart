import 'package:np2026fe/screens/anagrafiche/Ingredient/IngredientImpl.dart';
import 'package:np2026fe/screens/anagrafiche/products/product.dart';
import 'package:np2026fe/screens/anagrafiche/tipologie/TipologiaIngredienti.dart';

class staticRoute {

 static Map<String, dynamic> routeSys = {
      'Tipologie ingredienti' : TipologiaIngredienti(),
      'Ingredienti': IngredientImpl(),
      'Prodotti': ProductImpl()
  };
}