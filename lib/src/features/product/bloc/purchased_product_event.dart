import 'package:meta/meta.dart';

@immutable
abstract class PurchasedProductEvent{}

class PurchasedProductDetailFetchEvent extends PurchasedProductEvent{

  final String outlet;

  PurchasedProductDetailFetchEvent({required this.outlet});

}

class PurchasedProductFetchEvent extends PurchasedProductEvent{

  final String products;

  PurchasedProductFetchEvent({required this.products});

}

class PurchasedStockDetailFetchEvent extends PurchasedProductEvent{

  final String outlet;

  PurchasedStockDetailFetchEvent({required this.outlet});

}

class PurchasedStockFetchEvent extends PurchasedProductEvent{

  final String products;

  PurchasedStockFetchEvent({required this.products});

}