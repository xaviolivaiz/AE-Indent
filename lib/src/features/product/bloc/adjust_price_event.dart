import 'package:meta/meta.dart';

@immutable
abstract class AdjustPriceEvent{}

class UpdateProductPriceEvent extends AdjustPriceEvent{

  final Map<String,dynamic> data;

  UpdateProductPriceEvent({required this.data});

}

class AdjustedProductsInitialFetchEvent extends AdjustPriceEvent{

  final bool isAdmin;
  final String outletName;

  AdjustedProductsInitialFetchEvent({required this.isAdmin, required this.outletName});

}