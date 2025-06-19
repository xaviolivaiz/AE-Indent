import 'package:meta/meta.dart';

@immutable
abstract class RemainingProductsEvent{}

class RemainingProductsInitialFetchEvent extends RemainingProductsEvent{

  final String date;
  final String shift;
  final String empId;
  final String assignedEmail;

  RemainingProductsInitialFetchEvent({required this.date, required this.shift, required this.empId, required this.assignedEmail});

}

class FetchRemainingProductEvent extends RemainingProductsEvent{

  final DateTime date;
  final int shift;
  final String empId;

  FetchRemainingProductEvent({required this.date, required this.shift,required this.empId});

}

class SearchRemainingProductEvent extends RemainingProductsEvent{

  final DateTime date;
  final int shift;
  final String empId;
  final String keyword;
  final String assignedEmail;

  SearchRemainingProductEvent({required this.date, required this.shift, required this.empId, required this.keyword, required this.assignedEmail});

}

class RemainingStocksInitialFetchEvent extends RemainingProductsEvent{

  final String empId;

  RemainingStocksInitialFetchEvent({required this.empId});

}

class SearchRemainingStockEvent extends RemainingProductsEvent{

  final String empId;
  final String keyword;

  SearchRemainingStockEvent({required this.empId, required this.keyword});

}