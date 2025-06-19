import 'package:ae_indent/src/features/auth/ui/login.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/cash_in_hand_detail.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/counter_cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/counter_cash_in_hand_detail.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/counter_sales_employee_cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/employee_cash_in_hand.dart';
import 'package:ae_indent/src/features/cash_in_hand/ui/employee_counter_cash_in_hand.dart';
import 'package:ae_indent/src/features/employee/ui/add_employee.dart';
import 'package:ae_indent/src/features/employee/ui/delete_employee.dart';
import 'package:ae_indent/src/features/employee/ui/edit_employee.dart';
import 'package:ae_indent/src/features/employee/ui/employees.dart';
import 'package:ae_indent/src/features/inventory/ui/admin_dashboard.dart';
import 'package:ae_indent/src/features/inventory/ui/admin_home.dart';
import 'package:ae_indent/src/features/inventory/ui/counter_admin_dashboard.dart';
import 'package:ae_indent/src/features/inventory/ui/counter_employee_dashboard.dart';
import 'package:ae_indent/src/features/inventory/ui/counter_employee_home.dart';
import 'package:ae_indent/src/features/inventory/ui/counter_sales_employee_dashboard.dart';
import 'package:ae_indent/src/features/inventory/ui/employee_home.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/add_outlet_response.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/outlet_detail.dart';
import 'package:ae_indent/src/features/outlet/ui/update_outlet.dart';
import 'package:ae_indent/src/features/outlet/ui/update_outlet_response.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/counter_employee_outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/counter_outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/counter_outstanding_balance_detail.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/counter_sales_employee_outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/employee_outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance.dart';
import 'package:ae_indent/src/features/outstanding_balance/ui/outstanding_balance_detail.dart';
import 'package:ae_indent/src/features/product/ui/add_product_response.dart';
import 'package:ae_indent/src/features/product/ui/add_products.dart';
import 'package:ae_indent/src/features/product/ui/adjust_price.dart';
import 'package:ae_indent/src/features/product/ui/load/add_counter_load.dart';
import 'package:ae_indent/src/features/product/ui/load/add_counter_sales_load_response.dart';
import 'package:ae_indent/src/features/product/ui/load/add_load.dart';
import 'package:ae_indent/src/features/product/ui/load/add_load_response.dart';
import 'package:ae_indent/src/features/product/ui/load/load_date.dart';
import 'package:ae_indent/src/features/product/ui/load/load_shift.dart';
import 'package:ae_indent/src/features/product/ui/products.dart';
import 'package:ae_indent/src/features/product/ui/purchased/counter_purchased_details.dart';
import 'package:ae_indent/src/features/product/ui/purchased/counter_purchased_outlets.dart';
import 'package:ae_indent/src/features/product/ui/purchased/counter_purchased_products.dart';
import 'package:ae_indent/src/features/product/ui/purchased/purchased_details.dart';
import 'package:ae_indent/src/features/product/ui/purchased/purchased_outlets.dart';
import 'package:ae_indent/src/features/product/ui/purchased/purchased_products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/counter_remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/remaining/remaining_products.dart';
import 'package:ae_indent/src/features/product/ui/update_product.dart';
import 'package:ae_indent/src/features/product/ui/update_product_response.dart';
import 'package:ae_indent/src/features/sales/ui/billing_outlets.dart';
import 'package:ae_indent/src/features/sales/ui/billing_overview.dart';
import 'package:ae_indent/src/features/sales/ui/billing_products.dart';
import 'package:ae_indent/src/features/sales/ui/billing_selection.dart';
import 'package:ae_indent/src/features/sales/ui/counter_billing_outlets.dart';
import 'package:ae_indent/src/features/sales/ui/counter_billing_overview.dart';
import 'package:ae_indent/src/features/sales/ui/counter_billing_products.dart';
import 'package:ae_indent/src/features/sales/ui/update_counter_sales_response.dart';
import 'package:ae_indent/src/features/sales/ui/update_sales_response.dart';
import 'package:ae_indent/src/features/services/ui/splash.dart';
import 'package:ae_indent/src/models/api_models/add_sale_model.dart' as add_sale_data;
import 'package:ae_indent/src/models/api_models/add_stock_sale_model.dart' as add_sale_sale;
import 'package:ae_indent/src/models/api_models/employee_data_model.dart' as employee_data;
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart' as load_data;
import 'package:ae_indent/src/models/api_models/outlets_data_model.dart' as outlets_data;
import 'package:ae_indent/src/models/api_models/products_data_model.dart' as product_data;
import 'package:ae_indent/src/models/api_models/purchased_product_detail_model.dart' as purchased_model;
import 'package:ae_indent/src/models/api_models/sales_filter_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart' as stocks_model;
import 'package:ae_indent/src/models/api_models/stocks_sales_model.dart' as stock_sales_model;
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
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<LoadDate>(
            builder: (BuildContext context) => LoadDate(
                empId: args.first,
              assignedEmail: args.last
            )
        );

      case RoutesName.loadShiftActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<LoadShift>(
            builder: (BuildContext context) => LoadShift(
              date: args.first,
                empId: args[1],
              assignedEmail: args.last
            )
        );

      case RoutesName.addLoadActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<AddLoad>(
            builder: (BuildContext context) => AddLoad(
              date: args.first,
              shift: args[1],
                empId: args[2],
              assignedEmail: args.last
            )
        );

      case RoutesName.updateProductActivity:
        return MaterialPageRoute<UpdateProduct>(
            builder: (BuildContext context) => UpdateProduct(
              data: settings.arguments as product_data.Data
            )
        );

      case RoutesName.updateProductResponseActivity:
        return MaterialPageRoute<UpdateProductResponse>(
            builder: (BuildContext context) => const UpdateProductResponse()
        );

      case RoutesName.remainingProductActivity:
        final List<String> args = settings.arguments as List<String>;
        return MaterialPageRoute<RemainingProducts>(
            builder: (BuildContext context) => RemainingProducts(
              empId: args.first,
              assignedEmail: args.last
            )
        );

      case RoutesName.updateSalesResponseActivity:
        return MaterialPageRoute<UpdateSalesResponse>(
            builder: (BuildContext context) => const UpdateSalesResponse()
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

      case RoutesName.outstandingBalanceDetailActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<OutstandingBalanceDetail>(
            builder: (BuildContext context) => OutstandingBalanceDetail(
                data: args.first as Data,
              empId: args.last
            )
        );

      case RoutesName.adminHomeActivity:
        return MaterialPageRoute<AdminHome>(
            builder: (BuildContext context) => const AdminHome()
        );

      case RoutesName.addEmployeeActivity:
        return MaterialPageRoute<AddEmployee>(
            builder: (BuildContext context) => AddEmployee(
              counterEmployees: settings.arguments as List<String>
            )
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

      case RoutesName.adjustPriceActivity:
        return MaterialPageRoute<AdjustPrice>(
            builder: (BuildContext context) => AdjustPrice(
              outletName: settings.arguments.toString()
            )
        );

      case RoutesName.outstandingBalanceActivity:
        return MaterialPageRoute<OutstandingBalance>(
            builder: (BuildContext context) => OutstandingBalance(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.updateOutletResponseActivity:
        return MaterialPageRoute<UpdateOutletResponse>(
            builder: (BuildContext context) => const UpdateOutletResponse()
        );

      case RoutesName.updateOutletActivity:
        return MaterialPageRoute<UpdateOutlet>(
            builder: (BuildContext context) => UpdateOutlet(
                data: settings.arguments as outlets_data.Data
            )
        );

      case RoutesName.purchasedOutletsActivity:
        return MaterialPageRoute<PurchasedOutlets>(
            builder: (BuildContext context) => const PurchasedOutlets()
        );

      case RoutesName.purchasedDetailsActivity:
        return MaterialPageRoute<PurchasedDetails>(
            builder: (BuildContext context) => PurchasedDetails(
                data: settings.arguments as outlets_data.Data
            )
        );

      case RoutesName.purchasedProductsActivity:
        return MaterialPageRoute<PurchasedDetails>(
            builder: (BuildContext context) => PurchasedProducts(
                data: settings.arguments as purchased_model.Data
            )
        );

      case RoutesName.employeeCounterCashInHandActivity:
        return MaterialPageRoute<EmployeeCounterCashInHand>(
            builder: (BuildContext context) => EmployeeCounterCashInHand(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.counterCashInHandActivity:
        return MaterialPageRoute<CounterCashInHand>(
            builder: (BuildContext context) => CounterCashInHand(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.counterRemainingProductsActivity:
        return MaterialPageRoute<CounterRemainingProducts>(
            builder: (BuildContext context) => CounterRemainingProducts(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.counterAdminDashboardActivity:
        return MaterialPageRoute<CounterAdminDashboard>(
            builder: (BuildContext context) => CounterAdminDashboard(
                data: settings.arguments as employee_data.Data
            )
        );

      case RoutesName.counterOutstandingBalanceActivity:
        return MaterialPageRoute<CounterOutstandingBalance>(
            builder: (BuildContext context) => CounterOutstandingBalance(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.addCounterLoadActivity:
        return MaterialPageRoute<AddCounterLoad>(
            builder: (BuildContext context) => AddCounterLoad(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.counterEmployeeDashboardActivity:
        return MaterialPageRoute<CounterEmployeeDashboard>(
            builder: (BuildContext context) => const CounterEmployeeDashboard()
        );

      case RoutesName.counterPurchasedOutletsActivity:
        return MaterialPageRoute<CounterPurchasedOutlets>(
            builder: (BuildContext context) => const CounterPurchasedOutlets()
        );

      case RoutesName.counterPurchasedDetailsActivity:
        return MaterialPageRoute<CounterPurchasedDetails>(
            builder: (BuildContext context) => CounterPurchasedDetails(
                data: settings.arguments as outlets_data.Data
            )
        );

      case RoutesName.counterPurchasedProductsActivity:
        return MaterialPageRoute<CounterPurchasedProducts>(
            builder: (BuildContext context) => CounterPurchasedProducts(
                data: settings.arguments as stock_sales_model.Data
            )
        );

      case RoutesName.counterBillingOutletsActivity:
        return MaterialPageRoute<CounterBillingOutlets>(
            builder: (BuildContext context) => const CounterBillingOutlets()
        );

      case RoutesName.counterBillingProductsActivity:
        return MaterialPageRoute<CounterBillingProducts>(
            builder: (BuildContext context) => CounterBillingProducts(
                data: settings.arguments as outlets_data.Data
            )
        );

      case RoutesName.updateCounterSalesResponseActivity:
        return MaterialPageRoute<UpdateCounterSalesResponse>(
            builder: (BuildContext context) => const UpdateCounterSalesResponse()
        );

      case RoutesName.counterBillingOverviewActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<CounterBillingOverview>(
            builder: (BuildContext context) => CounterBillingOverview(
                data: args.first as add_sale_sale.AddStockSaleModel,
                productData: args[1] as List<stocks_model.Data>,
                grandTotal: args[2],
                pendingTotal: args[3]
            )
        );

      case RoutesName.counterCashInHandDetailActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<CounterCashInHandDetail>(
            builder: (BuildContext context) => CounterCashInHandDetail(
                data: args.first as stock_sales_model.Data,
                empId: args.last
            )
        );

      case RoutesName.counterEmployeeOutstandingBalanceActivity:
        return MaterialPageRoute<CounterEmployeeOutstandingBalance>(
            builder: (BuildContext context) => CounterEmployeeOutstandingBalance(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.counterOutstandingBalanceDetailActivity:
        final List<dynamic> args = settings.arguments as List<dynamic>;
        return MaterialPageRoute<CounterOutstandingBalanceDetail>(
            builder: (BuildContext context) => CounterOutstandingBalanceDetail(
                data: args.first as stock_sales_model.Data,
                empId: args.last
            )
        );

      case RoutesName.counterEmployeeHomeActivity:
        return MaterialPageRoute<CounterEmployeeHome>(
            builder: (BuildContext context) => const CounterEmployeeHome()
        );

      case RoutesName.counterSalesEmployeeDashboardActivity:
        return MaterialPageRoute<CounterSalesEmployeeDashboard>(
            builder: (BuildContext context) => CounterSalesEmployeeDashboard(
                data: settings.arguments as employee_data.Data
            )
        );

      case RoutesName.counterSalesEmployeeCashInHandActivity:
        return MaterialPageRoute<CounterSalesEmployeeCashInHand>(
            builder: (BuildContext context) => CounterSalesEmployeeCashInHand(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.counterSalesEmployeeOutstandingBalanceActivity:
        return MaterialPageRoute<CounterSalesEmployeeOutstandingBalance>(
            builder: (BuildContext context) => CounterSalesEmployeeOutstandingBalance(
                empId: settings.arguments.toString()
            )
        );

      case RoutesName.addCounterSalesEmployeeLoadResponseActivity:
        return MaterialPageRoute<AddCounterSalesLoadResponse>(
            builder: (BuildContext context) => const AddCounterSalesLoadResponse()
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