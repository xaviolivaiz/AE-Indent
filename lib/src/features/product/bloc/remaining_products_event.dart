import 'package:meta/meta.dart';

@immutable
abstract class RemainingProductsEvent{}

class RemainingProductsInitialFetchEvent extends RemainingProductsEvent{

  final String date;
  final String shift;

  RemainingProductsInitialFetchEvent({required this.date, required this.shift});

}

class DatePickedEvent extends RemainingProductsEvent{

  final DateTime dateTime;

  DatePickedEvent({required this.dateTime});

}