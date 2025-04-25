import 'package:ae_indent/src/models/api_models/add_sale_model.dart';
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