import 'dart:io';
import 'dart:ui';

import 'package:ae_indent/firebase_options.dart';
import 'package:ae_indent/l10n/app_localization.dart';
import 'package:ae_indent/l10n/l10n.dart';
import 'package:ae_indent/src/features/language/bloc/language_bloc.dart';
import 'package:ae_indent/src/features/language/bloc/language_event.dart';
import 'package:ae_indent/src/features/language/bloc/language_state.dart';
import 'package:ae_indent/src/res/data_urls/local_keys.dart';
import 'package:ae_indent/src/utils/routes/routes.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:month_year_picker/month_year_picker.dart';
import 'package:path_provider/path_provider.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  FlutterError.onError = (FlutterErrorDetails errorDetails) {

    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);

  };

  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {

    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);

    return true;

  };

  final Directory appDocumentDirectory = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDirectory.path);

  await Hive.openBox(LocalKeys.authUserDataBox);
  await Hive.openBox(LocalKeys.userDataBox);

  await ScreenUtil.ensureScreenSize();

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    ScreenUtil.init(context);

    return BlocProvider<LanguageBloc>(
      create: (BuildContext context) => LanguageBloc()..add(LoadLocaleEvent()),
      child: BlocBuilder<LanguageBloc, LanguageState>(
        builder: (BuildContext context, LanguageState state){

          return ConnectivityAppWrapper(
              app: MaterialApp(
                  supportedLocales: L10n.all,
                  locale: state.locale,
                  localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                    MonthYearPickerLocalizations.delegate
                  ],
                  debugShowCheckedModeBanner: false,
                  onGenerateRoute: Routes.generateRouteSettings,
                  initialRoute: RoutesName.splashActivity,
                  builder: (BuildContext buildContext, Widget? widget) {

                    return ConnectivityWidgetWrapper(
                        disableInteraction: true,
                        height: 55,
                        message: AppLocalizations.of(context)?.noInternetConnection ?? 'No internet connection',
                        child: widget!
                    );

                  }
              )
          );

        }
      )
    );

  }

}