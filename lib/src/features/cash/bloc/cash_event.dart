import 'package:meta/meta.dart';

@immutable
abstract class CashEvent{}

class CashInitialFetchEvent extends CashEvent{}

class SearchOutletCashEvent extends CashEvent{

  final String text;

  SearchOutletCashEvent({required this.text});

}

class FilterOutletCashEvent extends CashEvent{

  final DateTime startDate;
  final DateTime endDate;

  FilterOutletCashEvent({required this.startDate, required this.endDate});

}

class DeleteOutletCashEvent extends CashEvent{

  final String id;

  DeleteOutletCashEvent(this.id);

}