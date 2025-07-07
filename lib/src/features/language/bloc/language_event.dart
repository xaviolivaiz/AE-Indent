import 'package:flutter/material.dart';

class LanguageEvent {}

class ChangeLocaleEvent extends LanguageEvent {

  final Locale locale;

  ChangeLocaleEvent(this.locale);

}

class LoadLocaleEvent extends LanguageEvent {}