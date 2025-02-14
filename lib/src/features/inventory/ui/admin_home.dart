import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {

  @override
  Widget build(BuildContext context) {

    return PopScope(
        onPopInvoked: (bool val)=> SystemChannels.platform.invokeMethod('SystemNavigator.pop'),
        child: Scaffold(

        )
    );

  }

}