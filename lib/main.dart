import 'package:ae_indent/firebase_options.dart';
import 'package:ae_indent/src/features/auth/cubit/email_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/cubit/google_auth_cubit.dart';
import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
        BlocProvider<GoogleAuthCubit>(
            create: (_) => GoogleAuthCubit()
        ),
        BlocProvider<EmailAuthCubit>(
            create: (_) => EmailAuthCubit()
        )
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const Login()
      )
    );

  }
}