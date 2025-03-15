import 'package:ae_indent/src/features/auth/ui/forget_password.dart';
import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:ae_indent/src/features/auth/ui/otp_auth.dart';
import 'package:ae_indent/src/features/auth/ui/register.dart';
import 'package:ae_indent/src/features/auth/ui/verification_result.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand_detail.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/employee_cash_in_hand.dart';
import 'package:ae_indent/src/features/employee/ui/add_employee.dart';
import 'package:ae_indent/src/features/employee/ui/delete_employee.dart';
import 'package:ae_indent/src/features/employee/ui/edit_employee.dart';
import 'package:ae_indent/src/features/employee/ui/employees.dart';
import 'package:ae_indent/src/features/inventory/ui/admin_dashboard.dart';
import 'package:ae_indent/src/features/inventory/ui/admin_home.dart';
import 'package:ae_indent/src/features/inventory/ui/employee_home.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet_response.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet_detail.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/employee_outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance_detail.dart';
import 'package:ae_indent/src/features/product/ui/add_product_response.dart';
import 'package:ae_indent/src/features/product/ui/add_products.dart';
import 'package:ae_indent/src/features/product/ui/load/add_load.dart';
import 'package:ae_indent/src/features/product/ui/load/add_load_response.dart';
import 'package:ae_indent/src/features/product/ui/load/load.dart';
import 'package:ae_indent/src/features/product/ui/load/load_date.dart';
import 'package:ae_indent/src/features/product/ui/load/load_shift.dart';
import 'package:ae_indent/src/features/product/ui/products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/employee_remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products_date.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products_shift.dart';
import 'package:ae_indent/src/features/product/ui/update_outlet_product.dart';
import 'package:ae_indent/src/features/product/ui/update_product_response.dart';
import 'package:ae_indent/src/features/sales/ui/billing_outlets.dart';
import 'package:ae_indent/src/features/sales/ui/billing_overview.dart';
import 'package:ae_indent/src/features/sales/ui/billing_products.dart';
import 'package:ae_indent/src/features/sales/ui/billing_selection.dart';
import 'package:ae_indent/src/features/sales/ui/sales_date.dart';
import 'package:ae_indent/src/features/sales/ui/sales_outlet.dart';
import 'package:ae_indent/src/features/sales/ui/sales_outlet_detail.dart';
import 'package:ae_indent/src/features/sales/ui/sales_product.dart';
import 'package:ae_indent/src/features/sales/ui/sales_shift.dart';
import 'package:ae_indent/src/features/sales/ui/update_sales_response.dart';
import 'package:ae_indent/src/features/services/ui/splash.dart';
import 'package:ae_indent/src/models/api_models/add_sale_model.dart' as add_sale_data;
import 'package:ae_indent/src/models/api_models/employee_data_model.dart' as employee_data;
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart' as load_data;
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

      case RoutesName.adminDashboardActivity:
        return MaterialPageRoute<AdminDashboard>(
            builder: (BuildContext context) => AdminDashboard(
              data: settings.arguments as employee_data.Data
            )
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
            builder: (BuildContext context) => LoadDate(
              empId: settings.arguments.toString()
            )
        );

      case RoutesName.loadShiftActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<LoadShift>(
            builder: (BuildContext context) => LoadShift(
              date: args.first,
              empId: args.last
            )
        );

      case RoutesName.addLoadActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<AddLoad>(
            builder: (BuildContext context) => AddLoad(
              date: args.first,
              shift: args[1],
              empId: args.last
            )
        );

      case RoutesName.updateOutletProductActivity:
        return MaterialPageRoute<UpdateOutletProduct>(
            builder: (BuildContext context) => UpdateOutletProduct(
              empId: settings.arguments.toString()
            )
        );

      case RoutesName.updateProductResponseActivity:
        return MaterialPageRoute<UpdateProductResponse>(
            builder: (BuildContext context) => const UpdateProductResponse()
        );

      case RoutesName.remainingProductDateActivity:
        return MaterialPageRoute<RemainingProductsDate>(
            builder: (BuildContext context) => RemainingProductsDate(
              empId: settings.arguments.toString()
            )
        );

      case RoutesName.remainingProductShiftActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<RemainingProductsShift>(
            builder: (BuildContext context) => RemainingProductsShift(
              date: args.first,
              empId: args.last
            )
        );

      case RoutesName.remainingProductActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<RemainingProducts>(
            builder: (BuildContext context) => RemainingProducts(
              date: args.first,
              shift: args[1],
              empId: args.last
            )
        );

      case RoutesName.saleDateActivity:
        return MaterialPageRoute<SalesDate>(
            builder: (BuildContext context) => SalesDate(
              empId: settings.arguments.toString()
            )
        );

      case RoutesName.salesShiftActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<SalesShift>(
            builder: (BuildContext context) => SalesShift(
              date: args.first,
              empId: args.last
            )
        );

      case RoutesName.salesOutletActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<SalesOutlet>(
            builder: (BuildContext context) => SalesOutlet(
                date: args.first,
                shift: args[1],
              empId: args.last
            )
        );

      case RoutesName.salesProductActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<SalesProduct>(
            builder: (BuildContext context) => SalesProduct(
              date: args[0],
              shift: args[1],
              data: args[2],
              empId: args[3]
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
                outlet: args[2] as outlets_data.Data,
              empId: args[3]
            )
        );

      case RoutesName.cashInHandActivity:
        return MaterialPageRoute<CashInHand>(
            builder: (BuildContext context) => CashInHand(
              empId: settings.arguments.toString()
            )
        );

      case RoutesName.cashInHandDetailActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<CashInHandDetail>(
            builder: (BuildContext context) => CashInHandDetail(
              data: args.first as Data,
              empId: args.last
            )
        );

      case RoutesName.outstandingBalanceActivity:
        return MaterialPageRoute<OutstandingBalance>(
            builder: (BuildContext context) => OutstandingBalance(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.outstandingBalanceDetailActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<OutstandingBalanceDetail>(
            builder: (BuildContext context) => OutstandingBalanceDetail(
                data: args.first as Data,
              empId: args.last
            )
        );

      case RoutesName.loadActivity:
        return MaterialPageRoute<Products>(
            builder: (BuildContext context) => Load(
              empId: settings.arguments.toString()
            )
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

      case RoutesName.deleteEmployeeActivity:
        return MaterialPageRoute<DeleteEmployee>(
            builder: (BuildContext context) => const DeleteEmployee()
        );

      case RoutesName.employeeHomeActivity:
        return MaterialPageRoute<EmployeeHome>(
            builder: (BuildContext context) => const EmployeeHome()
        );

      case RoutesName.employeeRemainingProductsActivity:
        return MaterialPageRoute<EmployeeRemainingProducts>(
            builder: (BuildContext context) => EmployeeRemainingProducts(
              empId: settings.arguments.toString()
            )
        );

      case RoutesName.billingSelectionActivity:
        return MaterialPageRoute<BillingSelection>(
            builder: (BuildContext context) => const BillingSelection()
        );

      case RoutesName.billingOutletsActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<BillingOutlets>(
            builder: (BuildContext context) => BillingOutlets(
              date: args.first,
              shift: args.last
            )
        );

      case RoutesName.billingProductsActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<BillingProducts>(
            builder: (BuildContext context) => BillingProducts(
                date: args[0],
                shift: args[1],
                data: args[2] as outlets_data.Data
            )
        );

      case RoutesName.billingOverviewActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<BillingOverview>(
            builder: (BuildContext context) => BillingOverview(
                data: args.first as add_sale_data.AddSaleModel,
              productData: args[1] as List<load_data.Data>,
              grandTotal: args[2],
              pendingTotal: args[3]
            )
        );

      case RoutesName.employeeCashInHandActivity:
        return MaterialPageRoute<EmployeeCashInHand>(
            builder: (BuildContext context) => EmployeeCashInHand(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.employeeOutstandingBalanceActivity:
        return MaterialPageRoute<EmployeeOutstandingBalance>(
            builder: (BuildContext context) => EmployeeOutstandingBalance(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.addProductResponseActivity:
        return MaterialPageRoute<AddProductResponse>(
            builder: (BuildContext context) => const AddProductResponse()
        );

      case RoutesName.addOutletResponseActivity:
        return MaterialPageRoute<AddOutletResponse>(
            builder: (BuildContext context) => const AddOutletResponse()
        );

      case RoutesName.addLoadResponseActivity:
        return MaterialPageRoute<AddLoadResponse>(
            builder: (BuildContext context) => const AddLoadResponse()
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