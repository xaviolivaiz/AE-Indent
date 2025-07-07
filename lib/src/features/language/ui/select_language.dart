import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/src/features/language/bloc/language_bloc.dart';
import 'package:ae_indent/src/features/language/bloc/language_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SelectLanguage extends StatelessWidget {
  const SelectLanguage({super.key});

  @override
  Widget build(BuildContext context) {

    return SimpleDialog(
      title: Text(AppLocalizations.of(context)!.changeLanguage),
      children: [
        SimpleDialogOption(
            onPressed: () {
              context.read<LanguageBloc>().add(ChangeLocaleEvent(const Locale('en')));
              Navigator.pop(context);
            },
            child: const Text('English')
        ),
        SimpleDialogOption(
            onPressed: () {
              context.read<LanguageBloc>().add(ChangeLocaleEvent(const Locale('ta')));
              Navigator.pop(context);
            },
            child: const Text('தமிழ்')
        ),
        SimpleDialogOption(
          onPressed: () {
            context.read<LanguageBloc>().add(ChangeLocaleEvent(const Locale('ml')));
            Navigator.pop(context);
          },
          child: const Text('മലയാളം')
        )
      ]
    );

  }

}