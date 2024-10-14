import 'dart:io';

import 'package:ae_indent/firebase_options.dart';
import 'package:ae_indent/src/models/provider_models/cash_in_hand_provider.dart';
import 'package:ae_indent/src/models/provider_models/outstanding_balance_provider.dart';
import 'package:ae_indent/src/models/provider_models/sales_provider.dart';
import 'package:ae_indent/src/res/data_urls/local_keys.dart';
import 'package:ae_indent/src/utils/routes/routes.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:nested/nested.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  final Directory appDocumentDirectory = await getApplicationDocumentsDirectory();
  Hive.init(appDocumentDirectory.path);

  await Hive.openBox(LocalKeys.authUserDataBox);
  await Hive.openBox(LocalKeys.userDataBox);

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: <SingleChildWidget>[
        ChangeNotifierProvider<SalesProvider>(
            create: (BuildContext context) => SalesProvider()
        ),
        ChangeNotifierProvider<CashInHandProvider>(
            create: (BuildContext context) => CashInHandProvider()
        ),
        ChangeNotifierProvider<OutstandingBalanceProvider>(
            create: (BuildContext context) => OutstandingBalanceProvider()
        )
      ],
      child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateRoute: Routes.generateRouteSettings,
          initialRoute: RoutesName.splashActivity
      )
    );

  }

}