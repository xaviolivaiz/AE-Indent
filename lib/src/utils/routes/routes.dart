import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:ae_indent/src/features/inventory/ui/inventory_home.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet.dart';
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';

class Routes{

  static Route<dynamic> generateRouteSettings(RouteSettings settings){

    switch(settings.name){

      case RoutesName.loginActivity:
        return MaterialPageRoute<Login>(
            builder: (BuildContext context) => const Login()
        );

      case RoutesName.inventoryHomeActivity:
        return MaterialPageRoute<InventoryHome>(
            builder: (BuildContext context) => const InventoryHome()
        );

      case RoutesName.outletActivity:
        return MaterialPageRoute<Outlet>(
            builder: (BuildContext context) => const Outlet()
        );

      case RoutesName.addOutletActivity:
        return MaterialPageRoute<AddOutlet>(
            builder: (BuildContext context) => const AddOutlet()
        );

      default:
        return MaterialPageRoute<Scaffold>(
            builder: (_){

              return const Scaffold(
                body: Center(
                  child: Text(
                      'No route Found'
                  )
                )
              );

            }
        );

    }

  }

}