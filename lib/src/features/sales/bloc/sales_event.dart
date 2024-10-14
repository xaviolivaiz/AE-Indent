import 'package:meta/meta.dart';

@immutable
abstract class SalesEvent{}

class DatePickedEvent extends SalesEvent{

  final DateTime dateTime;

  DatePickedEvent({required this.dateTime});

}

class AddSalesEvent extends SalesEvent{

  final Map<String,dynamic> data;

  AddSalesEvent({required this.data});

}

class SalesFilteredProductEvent extends SalesEvent{

  final Map<String,String> data;

  SalesFilteredProductEvent({required this.data});

}

class SalesOutletDetailEvent extends SalesEvent{

  final String outletName;

  SalesOutletDetailEvent({required this.outletName});

}