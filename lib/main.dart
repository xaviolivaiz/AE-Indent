import 'dart:io';

import 'package:ae_indent/firebase_options.dart';
import 'package:ae_indent/src/res/data_urls/local_keys.dart';
import 'package:ae_indent/src/utils/routes/routes.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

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

    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: Routes.generateRouteSettings,
        initialRoute: RoutesName.splashActivity
    );

  }

}