import 'package:meta/meta.dart';

@immutable
abstract class CashEvent{}

class CashInitialFetchEvent extends CashEvent{}

class SearchOutletCashEvent extends CashEvent{

  final String text;

  SearchOutletCashEvent({required this.text});

}