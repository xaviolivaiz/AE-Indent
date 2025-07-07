import 'package:ae_indent/src/features/language/bloc/language_event.dart';
import 'package:ae_indent/src/features/language/bloc/language_state.dart';
import 'package:ae_indent/src/res/data_urls/local_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {

  LanguageBloc() : super(LanguageState(const Locale('en'))) {
    on<LoadLocaleEvent>((LoadLocaleEvent event, Emitter<LanguageState> emit) async{

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String languageCode = prefs.getString(LocalKeys.languageCode) ?? 'en';

      emit(LanguageState(Locale(languageCode)));

    });

    on<ChangeLocaleEvent>((ChangeLocaleEvent event, Emitter<LanguageState> emit) async{

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(LocalKeys.languageCode, event.locale.languageCode);
      emit(LanguageState(event.locale));

    });

  }

}