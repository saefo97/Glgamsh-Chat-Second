import 'package:flutter/cupertino.dart';

class ThemeProvider extends ChangeNotifier{
  bool isDark = false;

  get isDarkMode => isDark;

  toggleTheme (){
    isDark=!isDark;
    notifyListeners();
  }

}
