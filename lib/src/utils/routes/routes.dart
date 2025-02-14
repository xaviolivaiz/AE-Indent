import 'package:ae_indent/src/features/auth/ui/forget_password.dart';
import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:ae_indent/src/features/auth/ui/otp_auth.dart';
import 'package:ae_indent/src/features/auth/ui/register.dart';
import 'package:ae_indent/src/features/auth/ui/verification_result.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand_detail.dart';
import 'package:ae_indent/src/features/employee/ui/add_employee.dart';
import 'package:ae_indent/src/features/employee/ui/edit_employee.dart';
import 'package:ae_indent/src/features/employee/ui/employees.dart';
import 'package:ae_indent/src/features/inventory/ui/admin_home.dart';
import 'package:ae_indent/src/features/inventory/ui/home.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet_detail.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance_detail.dart';
import 'package:ae_indent/src/features/product/ui/add_products.dart';
import 'package:ae_indent/src/features/product/ui/load/add_load.dart';
import 'package:ae_indent/src/features/product/ui/load/load.dart';
import 'package:ae_indent/src/features/product/ui/load/load_date.dart';
import 'package:ae_indent/src/features/product/ui/load/load_shift.dart';
import 'package:ae_indent/src/features/product/ui/products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products_date.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products_shift.dart';
import 'package:ae_indent/src/features/product/ui/update_outlet_product.dart';
import 'package:ae_indent/src/features/product/ui/update_product_response.dart';
import 'package:ae_indent/src/features/sales/ui/sales_date.dart';
import 'package:ae_indent/src/features/sales/ui/sales_outlet.dart';
import 'package:ae_indent/src/features/sales/ui/sales_outlet_detail.dart';
import 'package:ae_indent/src/features/sales/ui/sales_product.dart';
import 'package:ae_indent/src/features/sales/ui/sales_shift.dart';
import 'package:ae_indent/src/features/sales/ui/update_sales_response.dart';
import 'package:ae_indent/src/features/services/ui/splash.dart';
import 'package:ae_indent/src/models/api_models/employee_data_model.dart' as employee_data;
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlets_data;
import 'package:ae_indent/src/models/api_models/registration_data_model.dart';
import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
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
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<OtpAuth>(
            builder: (BuildContext context) => OtpAuth(
              data: args.first as RegistrationDataModel,
              otp: args.last
            )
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

      case RoutesName.loadDateActivity:
        return MaterialPageRoute<LoadDate>(
            builder: (BuildContext context) => const LoadDate()
        );

      case RoutesName.loadShiftActivity:
        return MaterialPageRoute<LoadShift>(
            builder: (BuildContext context) => LoadShift(
              date: settings.arguments.toString()
            )
        );

      case RoutesName.addLoadActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<AddLoad>(
            builder: (BuildContext context) => AddLoad(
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

      case RoutesName.remainingProductDateActivity:
        return MaterialPageRoute<RemainingProductsDate>(
            builder: (BuildContext context) => const RemainingProductsDate()
        );

      case RoutesName.remainingProductShiftActivity:
        return MaterialPageRoute<RemainingProductsShift>(
            builder: (BuildContext context) => RemainingProductsShift(
              date: settings.arguments.toString()
            )
        );

      case RoutesName.remainingProductActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<RemainingProducts>(
            builder: (BuildContext context) => RemainingProducts(
              date: args.first,
              shift: args.last
            )
        );

      case RoutesName.saleDateActivity:
        return MaterialPageRoute<SalesDate>(
            builder: (BuildContext context) => const SalesDate()
        );

      case RoutesName.salesShiftActivity:
        return MaterialPageRoute<SalesShift>(
            builder: (BuildContext context) => SalesShift(
              date: settings.arguments.toString()
            )
        );

      case RoutesName.salesOutletActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<SalesOutlet>(
            builder: (BuildContext context) => SalesOutlet(
                date: args.first,
                shift: args.last
            )
        );

      case RoutesName.salesProductActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<SalesProduct>(
            builder: (BuildContext context) => SalesProduct(
              date: args[0],
              shift: args[1],
              data: args[2]
            )
        );

      case RoutesName.updateSalesResponseActivity:
        return MaterialPageRoute<UpdateSalesResponse>(
            builder: (BuildContext context) => const UpdateSalesResponse()
        );

      case RoutesName.salesOutletDetailActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<SalesOutletDetail>(
            builder: (BuildContext context) => SalesOutletDetail(
                date: args[0],
                shift: args[1],
                outlet: args[2] as outlets_data.Data
            )
        );

      case RoutesName.cashInHandActivity:
        return MaterialPageRoute<CashInHand>(
            builder: (BuildContext context) => const CashInHand()
        );

      case RoutesName.cashInHandDetailActivity:
        return MaterialPageRoute<CashInHandDetail>(
            builder: (BuildContext context) => CashInHandDetail(
              data: settings.arguments as Data
            )
        );

      case RoutesName.outstandingBalanceActivity:
        return MaterialPageRoute<OutstandingBalance>(
            builder: (BuildContext context) => const OutstandingBalance()
        );

      case RoutesName.outstandingBalanceDetailActivity:
        return MaterialPageRoute<OutstandingBalanceDetail>(
            builder: (BuildContext context) => OutstandingBalanceDetail(
                data: settings.arguments as Data
            )
        );

      case RoutesName.loadActivity:
        return MaterialPageRoute<Products>(
            builder: (BuildContext context) => const Load()
        );

      case RoutesName.adminHomeActivity:
        return MaterialPageRoute<AdminHome>(
            builder: (BuildContext context) => const AdminHome()
        );

      case RoutesName.addEmployeeActivity:
        return MaterialPageRoute<AddEmployee>(
            builder: (BuildContext context) => const AddEmployee()
        );

      case RoutesName.employeesActivity:
        return MaterialPageRoute<Employees>(
            builder: (BuildContext context) => const Employees()
        );

      case RoutesName.editEmployeeActivity:
        return MaterialPageRoute<EditEmployee>(
            builder: (BuildContext context) => EditEmployee(
                data: settings.arguments as employee_data.Data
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