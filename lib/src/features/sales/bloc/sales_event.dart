import 'package:ae_indent/src/models/api_models/add_sale_model.dart';
import 'package:ae_indent/src/models/api_models/add_stock_sale_model.dart';
import 'package:meta/meta.dart';

@immutable
abstract class SalesEvent{}

class DatePickedEvent extends SalesEvent{

  final DateTime dateTime;

  DatePickedEvent({required this.dateTime});

}

class AddSalesEvent extends SalesEvent{

  final AddSaleModel data;

  AddSalesEvent({required this.data});

}

class SalesFilteredProductEvent extends SalesEvent{

  final String empId;
  final DateTime date;
  final int shift;

  SalesFilteredProductEvent({required this.empId, required this.date, required this.shift});

}

class SalesOutletDetailEvent extends SalesEvent{

  final String outletName;
  final String empId;

  SalesOutletDetailEvent({required this.outletName, required this.empId});

}

class SalesOutletProductDetailEvent extends SalesEvent{

  final String outletName;
  final String date;
  final String shift;
  final String empId;

  SalesOutletProductDetailEvent({required this.outletName, required this.date, required this.shift, required this.empId});

}

class SalesProductEvent extends SalesEvent{

  final String empId;

  SalesProductEvent({required this.empId});

}

class SearchSalesProductEvent extends SalesEvent{

  final String empId;
  final String keyword;

  SearchSalesProductEvent({required this.empId, required this.keyword});

}

class StocksSalesFilteredProductEvent extends SalesEvent{

  final String empId;

  StocksSalesFilteredProductEvent({required this.empId});

}

class StocksSalesOutletDetailEvent extends SalesEvent{

  final String outletName;
  final String empId;

  StocksSalesOutletDetailEvent({required this.outletName, required this.empId});

}

class StocksSalesProductEvent extends SalesEvent{

  final String empId;

  StocksSalesProductEvent({required this.empId});

}

class SearchStocksSalesProductEvent extends SalesEvent{

  final String empId;
  final String keyword;

  SearchStocksSalesProductEvent({required this.empId, required this.keyword});

}

class AddStockSalesEvent extends SalesEvent{

  final AddStockSaleModel data;

  AddStockSalesEvent({required this.data});

}

class SalesMonthFilteredProductEvent extends SalesEvent{

  final String empId;
  final int month;
  final int year;
  final int shift;

  SalesMonthFilteredProductEvent({required this.empId, required this.month, required this.year, required this.shift});

}

class StockSalesMonthFilteredProductEvent extends SalesEvent{

  final String empId;
  final int month;
  final int year;

  StockSalesMonthFilteredProductEvent({required this.empId, required this.month, required this.year});

}

class StockSalesDateFilteredProductEvent extends SalesEvent{

  final String empId;
  final DateTime date;

  StockSalesDateFilteredProductEvent({required this.empId, required this.date});

}