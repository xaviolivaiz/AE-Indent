import 'package:ae_indent/src/features/auth/ui/forget_password.dart';
import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:ae_indent/src/features/auth/ui/otp_auth.dart';
import 'package:ae_indent/src/features/auth/ui/register.dart';
import 'package:ae_indent/src/features/auth/ui/verification_result.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand_detail.dart';
import 'package:ae_indent/src/features/inventory/ui/home.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet_detail.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance_detail.dart';
import 'package:ae_indent/src/features/product/ui/add_products.dart';
import 'package:ae_indent/src/features/product/ui/products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products_shift.dart';
import 'package:ae_indent/src/features/product/ui/remaining/sort_remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/update_add_product.dart';
import 'package:ae_indent/src/features/product/ui/update_added_product.dart';
import 'package:ae_indent/src/features/product/ui/update_outlet_product.dart';
import 'package:ae_indent/src/features/product/ui/update_product.dart';
import 'package:ae_indent/src/features/product/ui/update_product_response.dart';
import 'package:ae_indent/src/features/product/ui/update_product_shift.dart';
import 'package:ae_indent/src/features/sales/ui/sales.dart';
import 'package:ae_indent/src/features/sales/ui/sales_detail.dart';
import 'package:ae_indent/src/features/sales/ui/sales_shift.dart';
import 'package:ae_indent/src/features/sales/ui/sales_updated.dart';
import 'package:ae_indent/src/features/sales/ui/sort_sales.dart';
import 'package:ae_indent/src/features/sales/ui/update_sales_response.dart';
import 'package:ae_indent/src/features/services/ui/splash.dart';
import 'package:ae_indent/src/models/outlets_data_model.dart' as outlets_data;
import 'package:ae_indent/src/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';

class Routes{

  static Route<dynamic> generateRouteSettings(RouteSettings settings){

    switch(settings.name){

      case RoutesName.loginActivity:
        return MaterialPageRoute<Login>(
            builder: (BuildContext context) => const Login()
        );

      case RoutesName.outletActivity:
        return MaterialPageRoute<Outlet>(
            builder: (BuildContext context) => const Outlet()
        );

      case RoutesName.addOutletActivity:
        return MaterialPageRoute<AddOutlet>(
            builder: (BuildContext context) => const AddOutlet()
        );

      case RoutesName.splashActivity:
        return MaterialPageRoute<Splash>(
            builder: (BuildContext context) => const Splash()
        );

      case RoutesName.registerActivity:
        return MaterialPageRoute<Register>(
            builder: (BuildContext context) => const Register()
        );

      case RoutesName.otpAuthActivity:
        return MaterialPageRoute<OtpAuth>(
            builder: (BuildContext context) => const OtpAuth()
        );

      case RoutesName.verificationResultActivity:
        return MaterialPageRoute<VerificationResult>(
            builder: (BuildContext context) => const VerificationResult()
        );

      case RoutesName.forgetPasswordActivity:
        return MaterialPageRoute<ForgetPassword>(
            builder: (BuildContext context) => const ForgetPassword()
        );

      case RoutesName.homeActivity:
        return MaterialPageRoute<Home>(
            builder: (BuildContext context) => const Home()
        );

      case RoutesName.productsActivity:
        return MaterialPageRoute<Products>(
            builder: (BuildContext context) => const Products()
        );

      case RoutesName.addProductActivity:
        return MaterialPageRoute<AddProducts>(
            builder: (BuildContext context) => const AddProducts()
        );

      case RoutesName.outletDetailActivity:
        return MaterialPageRoute<OutletDetail>(
            builder: (BuildContext context) => OutletDetail(
              data: settings.arguments as outlets_data.Data
            )
        );

      case RoutesName.updateProductActivity:
        return MaterialPageRoute<UpdateProduct>(
            builder: (BuildContext context) => const UpdateProduct()
        );

      case RoutesName.updateProductShiftActivity:
        return MaterialPageRoute<UpdateProductShift>(
            builder: (BuildContext context) => UpdateProductShift(
              date: settings.arguments.toString()
            )
        );

      case RoutesName.updateAddProductActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<UpdateAddProduct>(
            builder: (BuildContext context) => UpdateAddProduct(
              date: args.first,
              shift: args.last
            )
        );

      case RoutesName.updateOutletProductActivity:
        return MaterialPageRoute<UpdateOutletProduct>(
            builder: (BuildContext context) => const UpdateOutletProduct()
        );

      case RoutesName.updateProductResponseActivity:
        return MaterialPageRoute<UpdateProductResponse>(
            builder: (BuildContext context) => const UpdateProductResponse()
        );

      case RoutesName.sortRemainingProductActivity:
        return MaterialPageRoute<SortRemainingProducts>(
            builder: (BuildContext context) => const SortRemainingProducts()
        );

      case RoutesName.updateAddedProductActivity:
        return MaterialPageRoute<UpdateAddedProduct>(
            builder: (BuildContext context) => const UpdateAddedProduct()
        );

      case RoutesName.remainingProductShiftActivity:
        return MaterialPageRoute<RemainingProductsShift>(
            builder: (BuildContext context) => const RemainingProductsShift()
        );

      case RoutesName.remainingProductActivity:
        return MaterialPageRoute<RemainingProducts>(
            builder: (BuildContext context) => const RemainingProducts()
        );

      case RoutesName.sortSalesActivity:
        return MaterialPageRoute<SortSales>(
            builder: (BuildContext context) => const SortSales()
        );

      case RoutesName.salesShiftActivity:
        return MaterialPageRoute<SalesShift>(
            builder: (BuildContext context) => const SalesShift()
        );

      case RoutesName.salesActivity:
        return MaterialPageRoute<Sales>(
            builder: (BuildContext context) => const Sales()
        );

      case RoutesName.salesDetailActivity:
        return MaterialPageRoute<SalesDetail>(
            builder: (BuildContext context) => const SalesDetail()
        );

      case RoutesName.updateSalesResponseActivity:
        return MaterialPageRoute<UpdateSalesResponse>(
            builder: (BuildContext context) => const UpdateSalesResponse()
        );

      case RoutesName.salesUpdatedActivity:
        return MaterialPageRoute<SalesUpdated>(
            builder: (BuildContext context) => const SalesUpdated()
        );

      case RoutesName.cashInHandActivity:
        return MaterialPageRoute<CashInHand>(
            builder: (BuildContext context) => const CashInHand()
        );

      case RoutesName.cashInHandDetailActivity:
        return MaterialPageRoute<CashInHandDetail>(
            builder: (BuildContext context) => const CashInHandDetail()
        );

      case RoutesName.outstandingBalanceActivity:
        return MaterialPageRoute<OutstandingBalance>(
            builder: (BuildContext context) => const OutstandingBalance()
        );

      case RoutesName.outstandingBalanceDetailActivity:
        return MaterialPageRoute<OutstandingBalanceDetail>(
            builder: (BuildContext context) => const OutstandingBalanceDetail()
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