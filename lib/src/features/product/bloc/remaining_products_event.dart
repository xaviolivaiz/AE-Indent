import 'package:meta/meta.dart';

@immutable
abstract class RemainingProductEvent{}

class RemainingProductsInitialFetchEvent extends RemainingProductEvent{

  final String date;

  RemainingProductsInitialFetchEvent({required this.date});

}