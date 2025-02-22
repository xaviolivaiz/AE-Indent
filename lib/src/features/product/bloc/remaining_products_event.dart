import 'package:meta/meta.dart';

@immutable
abstract class RemainingProductsEvent{}

class RemainingProductsInitialFetchEvent extends RemainingProductsEvent{

  final String date;
  final String shift;
  final String empId;

  RemainingProductsInitialFetchEvent({required this.date, required this.shift, required this.empId});

}

class DatePickedEvent extends RemainingProductsEvent{

  final DateTime dateTime;

  DatePickedEvent({required this.dateTime});

}