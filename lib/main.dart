import 'dart:ui';

import 'package:ae_indent/firebase_options.dart';
import 'package:ae_indent/src/features/auth/cubit/email_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/cubit/google_auth_cubit.dart';
import 'package:ae_indent/src/utils/routes/routes.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nested/nested.dart';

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

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: <SingleChildWidget>[
        BlocProvider<GoogleAuthCubit>(
            create: (_) => GoogleAuthCubit()
        ),
        BlocProvider<EmailAuthCubit>(
            create: (_) => EmailAuthCubit()
        )
      ],
      child: ConnectivityAppWrapper(
        app: MaterialApp(
          debugShowCheckedModeBanner: false,
         onGenerateRoute: Routes.generateRouteSettings,
          initialRoute: RoutesName.inventoryHomeActivity,
          builder: (BuildContext context, Widget? widget){

            return ConnectivityWidgetWrapper(
              disableInteraction: true,
              height: 80,
              message: 'No internet connection',
              child: widget!
            );

          }
        )
      )
    );

  }

}