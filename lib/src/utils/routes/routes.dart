import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:ae_indent/src/features/cash/ui/cash_in_hand.dart';
import 'package:ae_indent/src/features/inventory/ui/inventory_home.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet_product.dart';
import 'package:ae_indent/src/features/outlet/ui/diary_outlets.dart';
import 'package:ae_indent/src/features/outlet/ui/diary_products.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet_detail.dart';
import 'package:ae_indent/src/features/product/ui/stocks.dart';
import 'package:ae_indent/src/models/outlet_data_model.dart';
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

      case RoutesName.outletDetailActivity:
        return MaterialPageRoute<OutletDetail>(
            builder: (BuildContext context) => OutletDetail(
              data: settings.arguments as OutletDataModel
            )
        );

      case RoutesName.addOutletProductActivity:
        return MaterialPageRoute<AddOutletProduct>(
            builder: (BuildContext context) => const AddOutletProduct()
        );

      case RoutesName.stocksActivity:
        return MaterialPageRoute<Stocks>(
            builder: (BuildContext context) => const Stocks()
        );

      case RoutesName.cashInHandActivity:
        return MaterialPageRoute<CashInHand>(
            builder: (BuildContext context) => const CashInHand()
        );

      case RoutesName.diaryOutletsActivity:
        return MaterialPageRoute<DiaryOutlets>(
            builder: (BuildContext context) => const DiaryOutlets()
        );

      case RoutesName.diaryProductsActivity:
        return MaterialPageRoute<DiaryProducts>(
            builder: (BuildContext context) => DiaryProducts(
                data: settings.arguments as OutletDataModel
            )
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