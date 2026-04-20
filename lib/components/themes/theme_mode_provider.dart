import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeModeProvider = NotifierProvider<ThemeModeProvider,bool>((){
  return ThemeModeProvider();
});

class ThemeModeProvider extends Notifier<bool>{
  @override
  build() {
    return false;
  }
  void switchTheme(){
    state = !state;
  }
}